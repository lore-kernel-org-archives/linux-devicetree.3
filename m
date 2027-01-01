Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798773591;
	b=jYPkTfhh0hAI3Xvx0tevwcYUjrM+DEbP3M8473CoAP1efF0Ed39wwxA00v9FTq2V3kvx
	 id/ZzhPQ+eij500Sr4iSI92II+3Mt89Jj1pg5cjbo8VSOgbYrLY8opMCqNW0bOq97aGox
	 RyxK+y/irkAR+oaLfnCipEqY11a+QKIQRoLg0scj4qorC21bu/7d0Tg6OK979yBdGtjyS
	 gSbPCK6OhUNYVruGfqsLgyj3dtBrEdJqBVwKdr9rd1+wqSVrJQbosnm9i0X4CaYe/hi9B
	 x1DVeUlVL0wrtOGrjDdcQ5naj4J9CJpslH2jCwKyIsdM09MqLFmal87g8UvS6HRCCrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798773591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JuGgpp7RrM7SJaSmlwWjM4h7OXuZIAc9NTHIH9q1hpc=;
	b=HGf90puHV9emATNdqC63STna077uATVHzVrOSHdyeqo2i3jYIyywURh4Q8Qs68oRAnlE
	 rUbs3SJX+Shp9pCMAyiODgTrocjBVOcAPQyhVRQ7M2QALfAjNVS7m97kPgQRhv4QxRXJ0
	 VVoUunjMVpEQUC/C5fC9kVqbKmSHZGF7mAb05VCWfHMwFq3rLJIrcDfFUAAf+bHPUjTsp
	 kPg6z9KtP/iCoQUKVKn29HVFMRQFdD27NRQdhQx2vIiOQSi2bW2238X3pNhfIWxYKrpy8
	 BAQvUeoxuEVRVhvR+oCTmsK0JFi+0KPn92VKBg6RbAJ1/93CbagL1nf9M8WaWxBP3/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3qmNhsf;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09AC0606A684
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 03:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09AC0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3qmNhsf
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bbf844da7dso3165538a91.3
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 19:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798773590; x=1799378390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JuGgpp7RrM7SJaSmlwWjM4h7OXuZIAc9NTHIH9q1hpc=;
        b=K3qmNhsfa+UJ2HhNI7G1Ns00ePn/+TFTiIX+fku90acNPquan06jEP8eSPrVqJ/Q/9
         hEDFZQxkfBYbMuT30YrYSMhQbELg0+Jv/aiezPQ5gnj5DaW2lJgqFzur1aZWT50FVHRr
         o8sbZ1FLhBFszaOwoEb9qmM8xv5OWmtbOjQXUPw/fiUPw9cGnGiAatGBltIp1VXDR/W9
         eIGWlMQWcMyOAy9SXO+558c0S2UM79A2CYHJJCMES/9sehWQdzsce7tbU+F5x1u7PgDY
         /lLENLF0Am8ERskgWfYW8ZTvi3st3QokULwt/7b7XsnJRPgJ8r8BJW82bXNCbbxRCtDv
         0XCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798773590; x=1799378390;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JuGgpp7RrM7SJaSmlwWjM4h7OXuZIAc9NTHIH9q1hpc=;
        b=kcXfQELph176yBjwbV4nJa8Syi2G1k/l9pYBcVMUZq7ccd4WFQNZ0Gr+LUIvjIbBzJ
         y/Sxxn7UZUFq4SaN+EhKSeNX1DvbGL2bSpnl9zSaXaurG8290kQ5Z8weq80gjwS74MkV
         ZU5evS6XcXdzERwXfrYU1WqvmMnwxz6UoJwfqdK5sJXuQ44T66QA7w3X8RG7MWppRXXC
         Dx4clsjFc+4DHFoPsGwx/2OFSRE8aeVj+DffSGxjf4zapTXNhDpDgx7HeTCSwhkD0Yqu
         QrxdeSdNbXz+hJFGB/aP8TlGfRxIb+UedRj6pk96CnhxrWJhVt+nb0PszrpoiEPBthZa
         rSxw==
X-Forwarded-Encrypted: i=1; AL+hErFrsFeub2XP1L/+rKrSn7xg1qhz/cFmLsiESx+HopDhQqkdQ075iGcmu79O9YbQfIWMpj0X7vy2hbrs@vger.kernel.org
X-Gm-Message-State: AB4q+uGYN0l0PABQxIa2JzUUTUaxh0fOBCFXlfn3qFF/Wy5KrG5W5M7I
	NwvH+ObNxhndoMFF/Yh/hHJfqVxS/+GzQuarAwcNKwULfz+QICF24CIc
X-Gm-Gg: AZFdTZf8uJN/txLLOZjqWZLl0zzDo6b7Lyn7xT/ZjxVpF+Q8Pv6mcRqeJx8HZBPM+uK
	sLv3bUvx8BjWARoSPRSFg82a+w++fhY8XrShPiYoUQ9eH7aZV5h/sptEoAKyNRlZWiac53w7cMB
	1fb/JB4mwpx8jRQxpKSKqZcCqLojP6PdhVmlSUL7v5MHfsmbZUszzrREOAPs+F4rQAoQHz2Twlb
	teaRQjJq6XWaLlsxFsXmfembFaHa+rwPOlAlEmUgxONVzKO69Z3i5Q7rTPomcHq32B6hssXKHa5
	c2c4xdK75ZChxuF7b3R0MO6el9iXjOo2Rt0Gpqohaa8V51wsj6JndObini6GWvnqRHjvxKgkf55
	HsVfWzAeivu9rynGAENGeJoVveS5c30oBzB6DUJgd4GmZ4nrAw4QGMpfCOBeifBjtFBtXkf0c9n
	s9tdq64Bqv5hXFkR23+7l3Z/+xy7tnUD7wnH5pTOT9vY+5I+JB8JhsSFbldJ9KV3GunZvg69epf
	CLqvB4nYHhAp4mn7tGYLzXvRr6Jo3CfmkQo5RHEamB2A8OBj2EBgVHJdpUh9WU59+heQkqU2A7W
	Jb9Ux8Nh/S8BVMIVLncZV41o+rf96ocuLu6ZoTFPoAoE2XEz8rnINQ1Mq8DkfGaPIaiYgAN/h5W
	aaO3I/3AN4CeypO3yZuzYBgknqkQPkQJa2Z+N50hYd9R882LNqp6ZCUunXyXNKuHzhYpBy1vSiN
	kjJpyCcsDTleSENhIxBrISgD1yAe1d/YotTdpenA==
X-Received: by 2002:a17:90b:3d8a:b0:3bc:2e3c:b7e3 with SMTP id 98e67ed59e1d1-3bc2e3cb8a3mr15873907a91.56.1798773590319;
        Thu, 31 Dec 2026 19:19:50 -0800 (PST)
Received: from zhang-vmware.localdomain ([171.83.83.142])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm68360175a91.0.2026.12.31.19.19.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:19:49 -0800 (PST)
From: Zhang Zichun <zichun.zhang.dev@gmail.com>
To: jic23@kernel.org,
	jagathjog1996@gmail.com
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	crofts@kernel.org
Subject: [PATCH v3 0/2] iio: imu: Add support for Bosch BMI423
Date: Fri,  1 Jan 2027 11:19:19 +0800
Message-Id: <20270101031921.26689-1-zichun.zhang.dev@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Hi all,

This series adds the Devicetree binding and initial I2C support for
the Bosch BMI423 6-axis IMU.

Tested on a Raspberry Pi 4B over I2C with an always-on supply.

Changes in v3:
- Add missing header includes (Joshua Crofts).
- Use unsigned int for register values and the chip ID
  (Sashiko, Jonathan Cameron).
- Make spacing consistent in bmi423_configure_imu()
  (Jonathan Cameron).
- Make the 2 us delay after I2C writes unconditional
  (Jonathan Cameron).

Link to v2:
https://lore.kernel.org/all/20261230042634.107495-1-zichun.zhang.dev@gmail.com/

I wrote most of the driver code myself and used OpenAI Codex and
Google Antigravity for implementation suggestions, code review,
test scripts and help with the patch descriptions.

Thanks,
Zhang Zichun

Zhang Zichun (2):
  dt-bindings: iio: imu: bmi323: Add Bosch BMI423
  iio: imu: Add initial support for Bosch BMI423

 .../bindings/iio/imu/bosch,bmi323.yaml        |   4 +-
 MAINTAINERS                                   |   5 +
 drivers/iio/imu/Kconfig                       |   1 +
 drivers/iio/imu/Makefile                      |   1 +
 drivers/iio/imu/bmi423/Kconfig                |  19 ++
 drivers/iio/imu/bmi423/Makefile               |   6 +
 drivers/iio/imu/bmi423/bmi423.h               |  13 +
 drivers/iio/imu/bmi423/bmi423_core.c          | 315 ++++++++++++++++++
 drivers/iio/imu/bmi423/bmi423_i2c.c           | 136 ++++++++
 9 files changed, 499 insertions(+), 1 deletion(-)
 create mode 100644 drivers/iio/imu/bmi423/Kconfig
 create mode 100644 drivers/iio/imu/bmi423/Makefile
 create mode 100644 drivers/iio/imu/bmi423/bmi423.h
 create mode 100644 drivers/iio/imu/bmi423/bmi423_core.c
 create mode 100644 drivers/iio/imu/bmi423/bmi423_i2c.c


base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a
-- 
2.34.1

