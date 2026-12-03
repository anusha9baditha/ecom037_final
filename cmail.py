import smtplib
from email.message import EmailMessage
def send_mail(to,subject,body):
    try:
        obj=smtplib.SMTP_SSL('smtp.gmail.com',465)
        obj.login('anusha@codegnan.com','syrm fnzn zxpx qpkv')
        msg=EmailMessage()
        msg['FROM']='anusha@codegnan.com'
        msg['SUBJECT']=subject
        msg['TO']=to
        msg.set_content(body)
        obj.send_message(msg)
        print('Email sent')
    except Exception as e:
        print('Could not sent email',str(e))