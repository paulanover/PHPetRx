import { Injectable, Logger } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import sgMail from '@sendgrid/mail';

@Injectable()
export class EmailService {
  private readonly logger = new Logger(EmailService.name);

  constructor(private readonly configService: ConfigService) {
    const apiKey = this.configService.get<string>('SENDGRID_API_KEY');
    if (apiKey && apiKey !== 'your-sendgrid-api-key') {
      sgMail.setApiKey(apiKey);
    } else {
      this.logger.warn('SendGrid API key not configured - email functionality disabled');
    }
  }

  /**
   * Send MFA verification code via email
   */
  async sendMfaCode(
    email: string,
    code: string,
    purpose: string,
    expiryMinutes: number,
  ): Promise<boolean> {
    try {
      const apiKey = this.configService.get<string>('SENDGRID_API_KEY');
      if (!apiKey || apiKey === 'your-sendgrid-api-key') {
        this.logger.warn(`Email sending disabled - would send MFA code to ${email}`);
        return true; // Return true for development
      }

      const fromEmail = this.configService.get('SENDGRID_FROM_EMAIL');
      const fromName = this.configService.get('SENDGRID_FROM_NAME');

      if (!fromEmail) {
        this.logger.error('SENDGRID_FROM_EMAIL not configured');
        return false;
      }

      const subject = this.getSubjectByPurpose(purpose);
      const htmlContent = this.generateMfaEmailTemplate(code, purpose, expiryMinutes);

      const msg = {
        to: email,
        from: {
          email: fromEmail,
          name: fromName || 'PetPal Connect',
        },
        subject,
        html: htmlContent,
      };

      await sgMail.send(msg);
      this.logger.log(`MFA code sent successfully to ${email} for ${purpose}`);
      return true;
    } catch (error) {
      this.logger.error(`Failed to send MFA code to ${email}:`, error);
      return false;
    }
  }

  /**
   * Send welcome email to new users
   */
  async sendWelcomeEmail(email: string, firstName: string): Promise<boolean> {
    try {
      const fromEmail = this.configService.get('SENDGRID_FROM_EMAIL');
      const fromName = this.configService.get('SENDGRID_FROM_NAME');

      const msg = {
        to: email,
        from: {
          email: fromEmail,
          name: fromName || 'PetPal Connect',
        },
        subject: 'Welcome to PetPal Connect! 🐾',
        html: this.generateWelcomeEmailTemplate(firstName),
      };

      await sgMail.send(msg);
      this.logger.log(`Welcome email sent successfully to ${email}`);
      return true;
    } catch (error) {
      this.logger.error(`Failed to send welcome email to ${email}:`, error);
      return false;
    }
  }

  /**
   * Send appointment confirmation email
   */
  async sendAppointmentConfirmation(
    email: string,
    appointmentDetails: {
      petName: string;
      vetName: string;
      clinicName: string;
      appointmentDate: string;
      appointmentTime: string;
      address: string;
    },
  ): Promise<boolean> {
    try {
      const fromEmail = this.configService.get('SENDGRID_FROM_EMAIL');
      const fromName = this.configService.get('SENDGRID_FROM_NAME');

      const msg = {
        to: email,
        from: {
          email: fromEmail,
          name: fromName || 'PetPal Connect',
        },
        subject: `Appointment Confirmed for ${appointmentDetails.petName} 🏥`,
        html: this.generateAppointmentConfirmationTemplate(appointmentDetails),
      };

      await sgMail.send(msg);
      this.logger.log(`Appointment confirmation sent successfully to ${email}`);
      return true;
    } catch (error) {
      this.logger.error(`Failed to send appointment confirmation to ${email}:`, error);
      return false;
    }
  }

  /**
   * Get email subject based on purpose
   */
  private getSubjectByPurpose(purpose: string): string {
    switch (purpose) {
      case 'login':
        return 'Your PetPal Connect Login Code';
      case 'registration':
        return 'Verify Your PetPal Connect Account';
      case 'password_reset':
        return 'Reset Your PetPal Connect Password';
      default:
        return 'Your PetPal Connect Verification Code';
    }
  }

  /**
   * Generate MFA email template
   */
  private generateMfaEmailTemplate(code: string, purpose: string, expiryMinutes: number): string {
    const purposeText = this.getPurposeText(purpose);
    
    return `
    <!DOCTYPE html>
    <html>
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>PetPal Connect - Verification Code</title>
        <style>
            body { font-family: Arial, sans-serif; line-height: 1.6; color: #333; }
            .container { max-width: 600px; margin: 0 auto; padding: 20px; }
            .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 30px; text-align: center; border-radius: 10px 10px 0 0; }
            .content { background: #f9f9f9; padding: 30px; border-radius: 0 0 10px 10px; }
            .code-box { background: white; border: 2px dashed #667eea; padding: 20px; text-align: center; margin: 20px 0; border-radius: 8px; }
            .code { font-size: 32px; font-weight: bold; color: #667eea; letter-spacing: 5px; }
            .footer { text-align: center; margin-top: 20px; color: #666; font-size: 14px; }
            .warning { background: #fff3cd; border: 1px solid #ffeaa7; padding: 15px; border-radius: 5px; margin: 20px 0; }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="header">
                <h1>🐾 PetPal Connect</h1>
                <p>Your trusted pet care companion</p>
            </div>
            <div class="content">
                <h2>Verification Code Required</h2>
                <p>Hello! ${purposeText}</p>
                
                <div class="code-box">
                    <p style="margin: 0; font-size: 16px; color: #666;">Your verification code is:</p>
                    <div class="code">${code}</div>
                </div>
                
                <div class="warning">
                    <strong>⚠️ Important:</strong>
                    <ul style="margin: 10px 0 0 0; padding-left: 20px;">
                        <li>This code expires in <strong>${expiryMinutes} minutes</strong></li>
                        <li>Don't share this code with anyone</li>
                        <li>If you didn't request this code, please ignore this email</li>
                    </ul>
                </div>
                
                <p>If you're having trouble, please contact our support team.</p>
                
                <p>Best regards,<br>The PetPal Connect Team</p>
            </div>
            <div class="footer">
                <p>© 2024 PetPal Connect. All rights reserved.</p>
                <p>This is an automated message, please do not reply to this email.</p>
            </div>
        </div>
    </body>
    </html>
    `;
  }

  /**
   * Generate welcome email template
   */
  private generateWelcomeEmailTemplate(firstName: string): string {
    return `
    <!DOCTYPE html>
    <html>
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Welcome to PetPal Connect</title>
        <style>
            body { font-family: Arial, sans-serif; line-height: 1.6; color: #333; }
            .container { max-width: 600px; margin: 0 auto; padding: 20px; }
            .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 30px; text-align: center; border-radius: 10px 10px 0 0; }
            .content { background: #f9f9f9; padding: 30px; border-radius: 0 0 10px 10px; }
            .feature { background: white; padding: 20px; margin: 15px 0; border-radius: 8px; border-left: 4px solid #667eea; }
            .footer { text-align: center; margin-top: 20px; color: #666; font-size: 14px; }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="header">
                <h1>🐾 Welcome to PetPal Connect!</h1>
                <p>Your journey to better pet care starts here</p>
            </div>
            <div class="content">
                <h2>Hello ${firstName}!</h2>
                <p>Thank you for joining PetPal Connect. We're excited to help you provide the best care for your furry friends!</p>
                
                <h3>What you can do with PetPal Connect:</h3>
                
                <div class="feature">
                    <h4>🔍 Find Trusted Veterinarians</h4>
                    <p>Discover qualified vets in your area with detailed profiles and reviews.</p>
                </div>
                
                <div class="feature">
                    <h4>📅 Easy Appointment Booking</h4>
                    <p>Book, reschedule, or cancel appointments with just a few taps.</p>
                </div>
                
                <div class="feature">
                    <h4>📋 Digital Medical Records</h4>
                    <p>Keep all your pet's health information organized and accessible.</p>
                </div>
                
                <div class="feature">
                    <h4>💳 Secure Payments</h4>
                    <p>Pay for services directly through the app with complete security.</p>
                </div>
                
                <p>Ready to get started? Add your pet's profile and find your first veterinarian!</p>
                
                <p>If you have any questions, our support team is here to help.</p>
                
                <p>Welcome aboard!<br>The PetPal Connect Team</p>
            </div>
            <div class="footer">
                <p>© 2024 PetPal Connect. All rights reserved.</p>
            </div>
        </div>
    </body>
    </html>
    `;
  }

  /**
   * Generate appointment confirmation template
   */
  private generateAppointmentConfirmationTemplate(details: any): string {
    return `
    <!DOCTYPE html>
    <html>
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Appointment Confirmed</title>
        <style>
            body { font-family: Arial, sans-serif; line-height: 1.6; color: #333; }
            .container { max-width: 600px; margin: 0 auto; padding: 20px; }
            .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 30px; text-align: center; border-radius: 10px 10px 0 0; }
            .content { background: #f9f9f9; padding: 30px; border-radius: 0 0 10px 10px; }
            .appointment-details { background: white; padding: 20px; border-radius: 8px; margin: 20px 0; }
            .detail-row { display: flex; justify-content: space-between; padding: 10px 0; border-bottom: 1px solid #eee; }
            .footer { text-align: center; margin-top: 20px; color: #666; font-size: 14px; }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="header">
                <h1>🏥 Appointment Confirmed</h1>
                <p>Your pet's health is our priority</p>
            </div>
            <div class="content">
                <h2>Great news! Your appointment is confirmed.</h2>
                
                <div class="appointment-details">
                    <h3>Appointment Details</h3>
                    <div class="detail-row">
                        <strong>Pet:</strong>
                        <span>${details.petName}</span>
                    </div>
                    <div class="detail-row">
                        <strong>Veterinarian:</strong>
                        <span>Dr. ${details.vetName}</span>
                    </div>
                    <div class="detail-row">
                        <strong>Clinic:</strong>
                        <span>${details.clinicName}</span>
                    </div>
                    <div class="detail-row">
                        <strong>Date:</strong>
                        <span>${details.appointmentDate}</span>
                    </div>
                    <div class="detail-row">
                        <strong>Time:</strong>
                        <span>${details.appointmentTime}</span>
                    </div>
                    <div class="detail-row">
                        <strong>Address:</strong>
                        <span>${details.address}</span>
                    </div>
                </div>
                
                <p><strong>What to bring:</strong></p>
                <ul>
                    <li>Your pet's vaccination records (if first visit)</li>
                    <li>List of current medications</li>
                    <li>Any questions or concerns you have</li>
                </ul>
                
                <p>We'll send you a reminder 24 hours before your appointment.</p>
                
                <p>Thank you for choosing PetPal Connect!</p>
            </div>
            <div class="footer">
                <p>© 2024 PetPal Connect. All rights reserved.</p>
            </div>
        </div>
    </body>
    </html>
    `;
  }

  /**
   * Get purpose text for email
   */
  private getPurposeText(purpose: string): string {
    switch (purpose) {
      case 'login':
        return 'You requested to log in to your PetPal Connect account. Please use the verification code below to complete your login.';
      case 'registration':
        return 'Thank you for signing up with PetPal Connect! Please use the verification code below to verify your email address and complete your registration.';
      case 'password_reset':
        return 'You requested to reset your PetPal Connect password. Please use the verification code below to proceed with resetting your password.';
      default:
        return 'Please use the verification code below to complete your request.';
    }
  }
}
