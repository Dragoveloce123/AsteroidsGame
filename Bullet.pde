class Bullet extends Floater
{
  public Bullet(Spaceship theShip)
  {
    corners = 0;
    myColor = color(255, 255, 0);
    myCenterX = theShip.getX();
    myCenterY = theShip.getY();
    myXspeed = theShip.getXspeed();
    myYspeed = theShip.getYspeed();
    myPointDirection = theShip.getPointDirection();
    accelerate(6.0);
  }

  public void move()
  {
    myCenterX += myXspeed;
    myCenterY += myYspeed;
  }

  public void show()
  {
    fill(myColor);
    stroke(myColor);
    ellipse((float)myCenterX, (float)myCenterY, 6, 6);
  }

  public double getX() { return myCenterX; }
  public double getY() { return myCenterY; }
}
