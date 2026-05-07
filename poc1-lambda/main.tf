
resource "aws_iam_role" "lambda_role" {
  name = "terraform_lambda_role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"

        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })
}


resource "aws_iam_role_policy_attachment" "lambda_policy" {
  role       = aws_iam_role.lambda_role.name

  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}


resource "aws_lambda_function" "terraform_lambda" {

  function_name = "terraform-demo-lambda"

  filename      = "lambda.zip"

  handler       = "lambda_function.lambda_handler"

  runtime       = "python3.12"

  role          = aws_iam_role.lambda_role.arn

  source_code_hash = filebase64sha256("lambda.zip")
}