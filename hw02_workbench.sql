-- goit-rdb-hw-02
-- Структура таблиць для MySQL Workbench
-- Відповідає вимозі ДЗ: без наповнення конкретними значеннями

SET @OLD_UNIQUE_CHECKS = @@UNIQUE_CHECKS;
SET @OLD_FOREIGN_KEY_CHECKS = @@FOREIGN_KEY_CHECKS;
SET @OLD_SQL_MODE = @@SQL_MODE;

SET UNIQUE_CHECKS = 0;
SET FOREIGN_KEY_CHECKS = 0;
SET SQL_MODE = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

DROP SCHEMA IF EXISTS `hw02`;
CREATE SCHEMA IF NOT EXISTS `hw02` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `hw02`;

CREATE TABLE `clients` (
  `client_id` INT NOT NULL AUTO_INCREMENT,
  `client_name` VARCHAR(45) NOT NULL,
  `client_address_street` VARCHAR(45) NOT NULL,
  `client_address_hous` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`client_id`)
) ENGINE = InnoDB;

CREATE TABLE `orders` (
  `order_id` INT NOT NULL,
  `order_date` DATE NOT NULL,
  `client_id` INT NOT NULL,
  PRIMARY KEY (`order_id`),
  INDEX `fk_orders_client_idx` (`client_id` ASC) VISIBLE,
  CONSTRAINT `fk_orders_client`
    FOREIGN KEY (`client_id`)
    REFERENCES `clients` (`client_id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE = InnoDB;

CREATE TABLE `goods_in_orders` (
  `goods_id` INT NOT NULL,
  `goods_name` VARCHAR(45) NOT NULL,
  `goods_quantity` INT NOT NULL,
  `order_number` INT NOT NULL,
  PRIMARY KEY (`goods_id`),
  INDEX `fk_goods_in_orders_order_idx` (`order_number` ASC) VISIBLE,
  CONSTRAINT `fk_goods_in_orders_order`
    FOREIGN KEY (`order_number`)
    REFERENCES `orders` (`order_id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE = InnoDB;

SET SQL_MODE = @OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS = @OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS = @OLD_UNIQUE_CHECKS;
