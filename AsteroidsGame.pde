Spaceship ship;
Star[] stars;
ArrayList<Asteroid> rocks;
ArrayList<Bullet> bullets;

void setup() {
  size(600, 600);

  ship = new Spaceship();

  stars = new Star[100];
  for (int i = 0; i < stars.length; i++) {
    stars[i] = new Star();
  }

  rocks = new ArrayList<Asteroid>();
  for (int i = 0; i < 8; i++) {
    rocks.add(new Asteroid());
  }

  bullets = new ArrayList<Bullet>();
}

void draw() {
  background(0);

  for (int i = 0; i < stars.length; i++) {
    stars[i].show();
  }

  for (int i = 0; i < rocks.size(); i++) {
    Asteroid a = rocks.get(i);
    float d = dist((float)ship.getX(), (float)ship.getY(),
                   (float)a.getX(), (float)a.getY());
    if (d < 20) {
      rocks.remove(i);
      i--;
    } else {
      a.move();
      a.show();
    }
  }

  for (int i = 0; i < bullets.size(); i++) {
    Bullet b = bullets.get(i);
    b.move();
    b.show();
    if (b.getX() < 0 || b.getX() > width || b.getY() < 0 || b.getY() > height) {
      bullets.remove(i);
      i--;
    }
  }

  for (int i = rocks.size() - 1; i >= 0; i--) {
    for (int j = bullets.size() - 1; j >= 0; j--) {
      float d = dist((float)rocks.get(i).getX(), (float)rocks.get(i).getY(),
                     (float)bullets.get(j).getX(), (float)bullets.get(j).getY());
      if (d < 20) {
        rocks.remove(i);
        bullets.remove(j);
        break;
      }
    }
  }

  ship.show();
  ship.move();
}

void keyPressed() {
  if (keyCode == LEFT) {
    ship.turn(-5);
  }

  if (keyCode == RIGHT) {
    ship.turn(5);
  }

  if (keyCode == UP) {
    ship.accelerate(0.2);
  }

  if (key == ' ') {
    ship.hyperspace();
  }

  if (key == 'f') {
    bullets.add(new Bullet(ship));
  }
}
