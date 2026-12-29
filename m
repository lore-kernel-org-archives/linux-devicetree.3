Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537709;
	b=5nsSF1gxTIWx7e8Q9nR2PnkLRM0LqBMT+D+5jM2HSz7z1mqHLRe80OYswLo4+M3GaKP7
	 B8eQ4X6k4IE/7yeqjzyKLR8f6YmkuP0sqzDuu3bxbEng+Ei9Yxt3OKHKOsaFkNsFUywq7
	 92ZGf0m8MY/11Yo4ZaOexLg9cclYQY/Netev+bL1SwPF3/ZhU3dDNKa5IMr3G1z4FCAEa
	 RCAzutfGkhrAcInkr2uhCkaOVslgYkduhysdbFfN1GsuslFLG1LrneejE2HUBKclgCw2r
	 GF9lU+AMqvZ+K7xnvVoG/t1PLi7ncTlKS9h404YaoxZLCEdwozZnKKZlG/FJEiDHq8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aHvTj06RtZUnMMVmZbAduUNu7MbLEeoz7QiTlXEyCUw=;
	b=donxsVtqmD9lPHqB5lijjyZ+1B/UP9AesZ4zeIMEF8hws5bLt2Vr5IVJho0IQdJdOXdD
	 p+CiqRbcIc/B49qrVYskISvJUeYAaygvPVawP0xsyPfVGrka3R2selx5RlXf0iAJ3IWGA
	 lUD5ztxrWhzuJQPe94z0xv5PSenc9u7yZpjtd2UzzFptTLnDs+INCNRdInbQSFytaGVpz
	 r0kMzgrEmCOKNl6qWzco+23/eGzian11l3Ikq38KB/wpETOURltkblQ30vSbvsL48CVvh
	 uP0RFvZrvrbKf8Q1k0S+9yOzPrpZ5jLXCao0lxGufQLD82COrmto0eVp66HB6BFvhMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egQ4iblm;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9911D606A330
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9911D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egQ4iblm
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1d46385cc95so3253002c88.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 01:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798537708; x=1799142508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHvTj06RtZUnMMVmZbAduUNu7MbLEeoz7QiTlXEyCUw=;
        b=egQ4iblm0LvvG2pKG7lqMpwxxwIlpj9+9o+VG/NOG8MTfFNXhBRiBgWAY5OuaxITpd
         aUqtCIbzNndLMwHjRBDRL506cS8CtiLZ3v7o5lAWtV6P7U1gwzbcM/VHvXvPNixCb9Zh
         3I/zvvPWNDkloB7K0pe3aa6ARBjCX3+xn17dNV+WKxEF8k/gR9V3vOU0vQt1P9RvBd82
         Rz8WPhs4B6JQIRuXoMhQa9PDNWhPoHfNLEq0iJ9mDZzUetA8e4tI4pyNGsCxAzUNbeg/
         0g8TVTpdxdzzE+g2bpbpPfD/4+MB9oO0Hc3ICDzaNLZ45EGWZFNQSsMEa8J9z/N2Z5d5
         +vsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537708; x=1799142508;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHvTj06RtZUnMMVmZbAduUNu7MbLEeoz7QiTlXEyCUw=;
        b=fzEnjQ78/Q/lU2HbaJZ2ce9O83YzpErnj22m3ejJcLwHns17WlE8aq7veeDGGEwUJb
         rxOhBfZFB4zGwClKQBEtJfNHTKz8WYSZqi/Idevve00KWygDWci/1mmMAmBaqTTsZZq8
         8JD1rRJQh9K45USnx+RZyxkwoA0XzpaK8gx7Cp04cCFFQz2apRH+18aVaprcF18+bgiL
         zHfnmLuHf4AD8ONA6/jSpMg3dlD4tW6AgjBkPqzHbyVOjfhCsDwWMow7X9uPRgcvSjoV
         VWpo086ziyFzXV1EQHIdKuzZELje0ah2M9EIJt7PODHvOsqrsSNb6f5F/1tP2Eyw3bBE
         SkDA==
X-Forwarded-Encrypted: i=1; AL+hErGpnkSy7Fq7SnR/i4cxEmt79V1K7J6u748PgPvRlPWVG2v+WEipgi0jczoUDq0SniHEMI5q3n3EpqPc@vger.kernel.org
X-Gm-Message-State: AB4q+uEwcwbDmAZAwKd4ZRJMa5diX4/KpbTOFSuEa4zqAl9ZxIRhnsK9
	c8Tuv9lNjgAHFMXlkSD2WQCmcKOUZ3CpUfQuo/GA2Cd9P8fLChz4WMZP
X-Gm-Gg: AZFdTZd5OMyA5o4lLYZmQgEAEpDvgAOzJJUzBIH2kPF6EysSHRMqPca5kLQTAM4B2xk
	FolClX1lXc9XahNf45Hj6ZtY1kPqOMImpUYbnTkw2uXBdZP2XpEABK4evFFG9qdgv2AGy21nPYQ
	Z7rLfBbGm2DWWVljWGg8zNh5i/07rItZQ2JExS1V0vjsLr2ziDmEDJ85wfhyItmLIOqr2BKAQ3Y
	R3uhZ+kc188Y76nQ2ga9QSTbAGYCygFkac8XiRtHSBGjhdI4Ah68UmlDZ0FK6tT3N//OXkfMFbZ
	9U9U+dk3ESc9uondF1mL1KCWR52h9lCAkUemwCJwMWIruvTU+6M0sBs5Ricqd95jJlt78Tk55ql
	VWD2t+NFGI7nvQHiJRqLJSVQYCU5w2D9hecWhmsrrBRNOu+dnVOoc8FLhWsN1JcA0zH37dQWSJK
	sS+C3nQ4zJTdCwo6L/sJiTZ7wZEDht1ce95kP4zheeAP6XgocxUia163tW06BlYIDJe0O+3Fjgb
	fAEmMvooAe/9XBdlo9/rFoY3a9NrVCMgdXgSp/iU5v4rj06VJk32li9EvycwwqiX2R2jU/oUrB1
	MNYjIGjZDTHTJtkilqAd+nQBfA1Jn/2GXAFIQ+Gy40NiNVDBMav6s6XCsAbu0zJuhPyowG1Acs7
	EesxCxvVvHT/AyKrXPeyXGA==
X-Received: by 2002:a05:701a:cc4b:10b0:1b5:1a6c:af64 with SMTP id a92af1059eb24-1c9b8186185mr22498218c88.17.1798537707419;
        Tue, 29 Dec 2026 01:48:27 -0800 (PST)
Received: from not-op-Victus-by-HP-Gaming-Laptop-15-fb3xxx ([2409:40d2:54:87a2:b8ce:da1f:a9b0:f8c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm102560134c88.11.2026.12.29.01.48.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:48:26 -0800 (PST)
From: Akshat Chandra <notmissinge@gmail.com>
To: jic23@kernel.org,
	linux-iio@vger.kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	Akshat Chandra <notmissinge@gmail.com>
Subject: [PATCH v3 0/3] iio: chemical: add support for SGP41 sensor
Date: Tue, 29 Dec 2026 15:17:53 +0530
Message-ID: <20261229094756.105166-1-notmissinge@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The SGP41 is a gas sensor used for air quality monitoring by sensing
VOC and NOx.

This driver follows the approach of exposing raw VOC and NOx signals
to userspace, where the gas-index algorithm can be applied.

Temperature and relative humidity compensation are supported and can
be configured through the driver's IIO attributes.

The SGP41 is similar to the existing SGP40, but requires its own driver
for the following reasons:

- It has a dedicated conditioning command that must be performed before
  raw measurements.
- A measurement returns a 6-byte response containing two raw tick
  values, each with its own CRC, rather than the SGP40's single value.
- It supports both VOC and NOx measurements and requires the heater to
  be powered off after use.

The series consists of three patches:

  1/3: dt-bindings: iio: chemical: Add Sensirion SGP41
       Add a dedicated Device Tree binding, including the VDD supply.
  2/3: iio: chemical: Add support for Sensirion SGP41
       Add the IIO driver for the sensor.
  3/3: Documentation: ABI: Document SGP41 IIO attributes
       Document the driver's IIO sysfs attributes.

Changes in v3:
- Added runtime PM with a 1-second autosuspend delay.
- Improved the error handling of the driver.
- Cleaned the code and fixed indentation errors.
- Replaced remove() with devm_add_action_or_reset().
- Used additional devm-managed APIs for resource management.
- Added documentation for SGP41 IIO attributes.
- Initialize the CRC8 lookup table only once using DO_ONCE().

Changes in v2:
- Split the binding and driver into separate patches.
- Added a dedicated Device Tree binding documenting the VDD supply.
- Updated the driver and patch descriptions following review feedback.
- Fixed issues in the driver.

Link: https://lore-kernel.gnuweeb.org/lkml/20261115055941.362185-3-notmissinge%40gmail.com/

---

v1: https://patchew.org/linux/20260831151235.64076-1-notmissinge@gmail.com/

Akshat Chandra (3):
  dt-bindings: iio: chemical: Add Sensirion SGP41
  iio: chemical: Add support for Sensirion SGP41
  Documentation: ABI: Document SGP41 IIO attributes

 .../ABI/testing/sysfs-bus-iio-chemical-sgp41  |  38 ++
 .../iio/chemical/sensirion,sgp41.yaml         |  48 ++
 drivers/iio/chemical/Kconfig                  |  11 +
 drivers/iio/chemical/Makefile                 |   1 +
 drivers/iio/chemical/sgp41.c                  | 570 ++++++++++++++++++
 5 files changed, 668 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-bus-iio-chemical-sgp41
 create mode 100644 Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml
 create mode 100644 drivers/iio/chemical/sgp41.c

--
2.53.0
