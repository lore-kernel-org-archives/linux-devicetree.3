Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259065;
	b=m7vdZG3PCqE9il0VImnOZOTHqP/l3HmkmNK0ALPPXKQNTbkPVGGlVtsDyWYLgGtRQFho
	 eJkaicO9XnVdfW4c1nfZPq99xPcOel+8n7xUuqbs1fI/j1PjJduy1VcSwjtmUC6leEpX5
	 PS28zaJk52pF3chfhX0c8p00PtvzDdr7XrBaXVR/kqmSr91fzON8mpvoZfSFEiWmT3nfc
	 8aY/RWL8uZMhYj9wQGo5q35rKLnXXJr5lo5yRHR+CE5JgrFWMEKSa/R9uGL/ruAgLqx6x
	 E0vKC0EyvbELaAMruQhjIUei6HJDGPhCujbSeVWTzOCZ1YQbWowFMd94lkcXH7Ld0IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dv+Ch4h+2YqE/MdCAcHh2XOGI1b6RZ+5RZK8G1C+E/Y=;
	b=WLwa9CY7Jt88UR/k21+zsavBctdINmFJFcmtArGqE6cmxgMf7AXRHx9ZEBthfRKFOGD6
	 Nw6M8ZeVkyUZFc28tgTkpde9eQfNEgdhmUxBiIeeW9I/VyeP0kpApXP/+TItdRkQhMwmB
	 y+PdU+Gq2uuSv1yDRa2VtdB8oU+5TBM5+GU8scMMGqWxwJEaFHLf07NiizmiVyPX1huPh
	 96hFmzw/jkENXtDF3OLaLgwobJou9WffDAw7HtJ4Xl1mVesD5+C6dzmRVTjp7EsDUYnBT
	 4aAX7Xva6bYHpg63tSh2xdqUZLopHQ6SKtoUuhwoZ6dqo/GSZoOgvcI8J5Vk0egoG2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJTHZY5c;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6368606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 00:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6368606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJTHZY5c
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b563e32936so9407980c88.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 16:51:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796259064; x=1796863864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dv+Ch4h+2YqE/MdCAcHh2XOGI1b6RZ+5RZK8G1C+E/Y=;
        b=RJTHZY5co+gukg7nZrg2TjhJ/VBO4I/KQtccZaulPFyMqL6KX57HegelyV1Y21Dj7o
         aNju9YsHD5hF97noJLhh8nbzp0YlQixkqN6qeik62YARqKlxRPBmAvt1oh1xsZtkXdf7
         xDrTQBsdSxvxpVElz4wlj4paKYv6Ie+XxJSlq+FrnTJFZQC55qit3YDoF8+vmqjJf20i
         doNsJWVpU+W+joAIAzozwoKagFQk7UHMX2imQMJkie/qqznUP8r5VqYy/NnecxBbAhGM
         mmOSVkHARKmBSRKB5JBsya2HHDhpunGSLld21/2u3iJE1ArIfOFc6U9CARXs2FoOvPD1
         zLfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796259064; x=1796863864;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dv+Ch4h+2YqE/MdCAcHh2XOGI1b6RZ+5RZK8G1C+E/Y=;
        b=hQU17AEEzx27buszwaZhVNhEs+FPw3zJ8puIN5UDmLymlCz4lHf7THkCm2bJpid41i
         PimPCnxC/o2d90TMM9Nyq1bcRKT6D5Dcvq6FhI+jOEdZmXs9gkQlxVSXiLlC309nAa//
         /ghXUyxAK9tpB+gqItjx80Q2vKw9ZCe/xtOEy92gSLXBAWPYlLhJOBB2URrN+jvoSgvW
         SQo4dtKaA8Pplvu/aDZc2kh8j12OyVViaY3bgY8zE8LfLn3VaCq0mMMHckovlL6g9dZG
         hcfP21G4xbL2ny0ZaH/7wwrFcMAVU9fBH5/z7grCydhX1+Q4HLvI55bBHLXFFg1pcYeV
         PK8w==
X-Forwarded-Encrypted: i=1; AL+hErEypk7nVTrnkcSOfp0WFErlevAHUC2aqBgcK9L9K9LJg3M2nl/xsqCWghIpicDzuXo6RK21fxfaqd5H@vger.kernel.org
X-Gm-Message-State: APuU4Z/8NWr+ws0m+wQItfwYmk2tGI1YTT5Ln2ziGnTXRLon83nBIrFD
	dAuIL7YDqqLz2VeRFYzOn4r/JAavJDgB4Pf5H22Q8K2GS9YBhAI1oFw=
X-Gm-Gg: AZFdTZdRSaYXU8UfpEdbt6KE2skIfhaUt0VsmYwdC9OlNWZtrQshFtasM+ewvTocW/r
	KajdxyhsdlnivIaZ4nMfnxbCqqRdk0IpmEWo5acaf7/pw9uhVYN0zrhEuwbICnMA3V6zSzdBir3
	Ysz0d3GtNXAFlOLfiU6CY499y2PukNU+Y+OxTlRlvv2zYuCIaLcqPt4SjDkodmUiDVbAovL4+Su
	x6PbR4flVkltCUdqzbCVxkYFWy2dzmSHLsKlLUci2VsoOkMYt7/W5Knoaia4UFrQtq69x5vTqOy
	I7NZ5GDFmNUet+tAV0+bOt7jka8F4cNv5lASYwJaXkEwBenZe0JyBCNLlIT8/o1vnS99rNOrQzg
	uqjEJBKJDCygoojmgtEzDtCwNipviJgjQQ1MLoQNd+JaK6mXButzbz+FVd0eSqxHjgLAMKOLcXV
	OBc7HqzY/FEnHTkfIa1gS7cnoGCGbHkW6a0VwF0fmpWxCR3VBNWUAp21eU+FuFQ/yx8nPhKVkjD
	AMfmE0lMvhuk1Oz648+DrS2faCV5sLJfTTd4RV6gs1WXswfs6sH/fvgmYhoXJBY3xofvoYP+qKR
	722Y5S5Uw4ljVl4zmSNufB+lZrdQiTO7AvnuYle5iapagJDtz1W69EKdEg==
X-Received: by 2002:a05:7022:b0c8:b0:1b3:a22e:b74d with SMTP id a92af1059eb24-1b5569225afmr37728482c88.34.1796259063807;
        Wed, 02 Dec 2026 16:51:03 -0800 (PST)
Received: from ydg-Zenbook-14-UM3406GA ([2001:2d8:822f:1401:ab9f:7461:de8f:c16c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm93787266c88.4.2026.12.02.16.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:51:03 -0800 (PST)
From: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Donggeun Yoo <donggeunyoo.kernel@gmail.com>
Subject: [PATCH 0/2] iio: proximity: Add ST STHS34PF80 driver
Date: Thu,  3 Dec 2026 09:50:53 +0900
Message-ID: <20261203005055.26666-1-donggeunyoo.kernel@gmail.com>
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

This series adds support for the STMicroelectronics STHS34PF80, an
infrared sensor for presence and motion detection.

Patch 1 adds the devicetree binding.
Patch 2 adds the IIO driver, which exposes the ambient temperature and
the object temperature over I2C.

Presence and motion detection, the interrupt, buffered capture and SPI
are not supported yet.

Tested on a Radxa ROCK 5B+.

Donggeun Yoo (2):
  dt-bindings: iio: proximity: Add ST STHS34PF80 infrared sensor
  iio: proximity: Add driver for ST STHS34PF80

 .../bindings/iio/proximity/st,sths34pf80.yaml |  86 ++++
 MAINTAINERS                                   |   7 +
 drivers/iio/proximity/Kconfig                 |  11 +
 drivers/iio/proximity/Makefile                |   1 +
 drivers/iio/proximity/sths34pf80.c            | 369 ++++++++++++++++++
 5 files changed, 474 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/proximity/st,sths34pf80.yaml
 create mode 100644 drivers/iio/proximity/sths34pf80.c


base-commit: 92c9d64c0cf749c8369403a32630562f0e855a6c
-- 
2.53.0

