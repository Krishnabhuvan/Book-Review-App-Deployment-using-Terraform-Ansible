resource "aws_key_pair" "book_key" {

  key_name = "book-key"

  public_key = file("${path.module}/book-key.pub")

}
