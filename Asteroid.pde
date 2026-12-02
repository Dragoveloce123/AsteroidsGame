class Asteroid extends Floater
{
  private double rotSpeed;

  public Asteroid()
  {
    corners = 8;
    xCorners = new int[corners];
    yCorners = new int[corners];
    for (int i = 0; i < corners; i++)
    {
      float angle = TWO_PI * i / corners;
      float radius = (float)(Math.random() * 8 + 10);
      xCorners[i] = (int)(radius * cos(angle));
      yCorners[i] = (int)(radius * sin(angle));
    }
    myColor = color(150);
    myCenterX = Math.random() * width;
    myCenterY = Math.random() * height;
    myXspeed = Math.random() * 2 - 1;
    myYspeed = Math.random() * 2 - 1;
    myPointDirection = Math.random() * 360;

    rotSpeed = Math.random() * 4 - 2;
  }

  public void move()
  {
    turn(rotSpeed);
    super.move();
  }

  public double getX() { return myCenterX; }
  public double getY() { return myCenterY; }
}
