Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871410;
	b=sqrLMAWkPjdhLPNx1L0UJfq1NYx1AMvXefrIpC2imr8yRJWsDFri2zuS9hX3kqH1MDV8
	 pXX2TY2DpmzCE7ntTojj0jaoUCmgs1emFdzyNHaJmMl08tsHkLl/BhXw+yqBLkVCRLqB5
	 Y/MfRKLG3mSkvKzEufbSxEbLzWDmBuzAIFZk5f5KTsNAzZ/V5LTOv6ldTCLbJ7Z4xG1pu
	 i3abPagw0ic3woLg+khklC3zmkFlTh0qy0rJuDqMzuFaQbPSat0HaJsu9R8Kcxm/9fOjD
	 p7Mf51nWlX1JO4qxKNJT9YjwFOq56ZhLfBVKdVJswMom8QCJbukKNdMAiy1cQrpiR0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SDb+k7B71FJUCw4kQRVDYfD863EF1n8sxNrr2PbcHp4=;
	b=D43tJw2vZ8uUHxJS7ICw+qr+EiN8Vhm6J6CG1/QUL9S9d0M6V3TqgZk2RWEcSpj72qne
	 5E4nlmVaqrfTSd+cB0cocyKTbY/MqNYaE1TKgfNsgmMt610b5A6IjrMwCBXe2olkQDrkE
	 d02xK8mdgLosl65AsJ6GOwCd9A1igR0GRvCJpSqvDgEwIikvdPtC5/PudygoGjbPo0hL2
	 4J633awApM553RYZ2n2rOhjMxCKI3AZpom/0F26ur1wF1fU+g/1DBlrJM9KrRjBEKEiy7
	 BXvwwqsRM/+/PGTJl4IctdaFq6bTvcCiP0DQ3KxnGUClk0kaAhpsDXU3zpf2KPsxihQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhWMEQNs;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CFA2606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CFA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhWMEQNs
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8bddb1172a4so308429b3a.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 18:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871410; x=1797476210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SDb+k7B71FJUCw4kQRVDYfD863EF1n8sxNrr2PbcHp4=;
        b=QhWMEQNsdTCZPwNFW51peSM/vr0+JgE78JgTIfRMN7zy6yE3wCz/E1OWo0ZG2WWO95
         2hicgnqoCVBm7gmikpaHez3oW4GpgFdzWDmz1jvXrnsuMg5jmuGkXF7UMk1DI9isnTKA
         K08YnzTCchciMgH7aiezTdDXSn1WfcrrDR97kqEASKJjd+ZUe0izuFq/jCt94XF3mGtc
         c1AIE/jSgOnIrnJ394H616+fQi55yNmM12YV3lmCmyT2ovaz+8AwEsY5FTFV203L0aNE
         RHD9HwDt8oc96tbOOqTEVjkiin3sOdrCloEHyWwMjnlfTuK/vntW61whYCX8xc+I+o0L
         hZsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871410; x=1797476210;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SDb+k7B71FJUCw4kQRVDYfD863EF1n8sxNrr2PbcHp4=;
        b=OBiz2ZFcxOHOyvHhSxbi7UqwiNAYnExO7kvBwROq1oNZFAJ+8qusetDabOb6bwC4jr
         krbgCW3VWuJohI2U1FcFujoAK7r1b3jPfl/WK1se6T58wpERDdoxwNkwW8desdro/D7V
         Cubi3Mnlqc5H71wCGbj4rTSwQixW6SkFfmhMwPlqel47TMBZTf/uzJ2U/6BMt17O7If0
         pcIwMATO+Ik28qwgofU7fVxLNQiIDvugdq3zCUMH8nzCKLdUJnzIU+uC9rsC2DyfoHE5
         iu/QEyzd+Bhn8290likY2IMhbkxAIZoU8e937quEfDnm6LImgIMGHRzjE/Kdf84vbyhu
         0pug==
X-Forwarded-Encrypted: i=1; AL+hErGuYmHAt2HP61tnemQSBsccB9LNiP2J+ficLbqJI1h/jZF6nt5CVfht30epd45QPlraSn+FQTsLLak7@vger.kernel.org
X-Gm-Message-State: AB4q+uEEJ01Z7nr6Uzp6VvnkguxJXKZDu/75FUZjFmFSzEYXNYTPfVBj
	Ne5wibhCKrLxThMKwW03WiYdL+0fYu4igb/yYfI90GdFpFJdINs2rwqK
X-Gm-Gg: AZFdTZdn7eGh3HMgh32BNHf1CBk0iiYSTK+GljGomcZc7QO7rm86trshJgozDN8Bgxm
	QfY7RgrMUA1jc4pVlPxfcX5OsXuUZT/gEJBrnDoChhAxsNRT5EgHqZ+VBuZayEf0i5QwOnV5zF+
	0rnw3BC4714zRmRNTr6z6XkqY3rpcA7cD070miG4SfsW8fhTzDah4dlQ62E7nBXV1hNwID5KF4J
	J2k7b7y2BzvNThmBqLjWGtxeTnC8TuMa4BccE3irgVAQL2Ik9DZyiZK3zlwp2KM0Jrx+eXb3d7n
	FyZ7jA/uFBfG7xJJcUyOMWzGP/MEQv4gPUvZDPf5rKeey1H8iewFX52GfVoLuhApi8J14CLSp7y
	uIiF4avxbEiBf6L6zXAh5+CCQJ5us706IVhS274swyWtL3EuQPax2GDqZRC9TtqzGFGqarBl9r2
	smjyhtVDNyzJ/UKfR+3+CuCkF3DVffKAH7mpdozi/EoQ4NHJZIV39LHwkdKAK7BhkYgVI6ydL+9
	oNf5qk50LkR34ibFDlyFdL8kk2oXRUS6pPxMCzrpumzQOpnNDOQBvD6M7eERtVaMgPzsYjremKr
	rzNvVVJ4reYhK+QwMCeZb2aloYox6/H+
X-Received: by 2002:a17:90b:3c05:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3b87f9342f7mr5245261a91.2.1796871409791;
        Wed, 09 Dec 2026 18:56:49 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f2c04sm610627a91.0.2026.12.09.18.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:56:49 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Alexey Charkov <alchark@flipper.net>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Fei Shao <fshao@chromium.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Kosina <jikos@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Kaehlcke <mka@chromium.org>,
	Rob Herring <robh@kernel.org>,
	Rudi Heitbaum <rudi@heitbaum.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] HID: xiaomi-elish: support the detachable keyboard
Date: Thu, 10 Dec 2026 10:56:08 +0800
Message-ID: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The Xiaomi Mi Pad 5 Pro keyboard cover connects through a pogo
connector to a board-level USB MCU, 3206:3ffc. The MCU stays
enumerated when the cover is removed, so a normal HID bind publishes
a keyboard that is not there and the desktop hides its on-screen
keyboard.

Power the MCU with onboard_usb_dev, then let a HID driver own the
four physical interfaces and publish native HID children only while
the cover is connected. Mouse and multitouch collections stay in the
descriptor. Detach waits for two valid replies a debounce interval
apart. Autosuspend is refused: runtime resume has been observed to
leave the MCU reporting a persistent TRX fault.

The USB binding describes the MCU supplies, the default pin state
and the optional notification interrupt. The board device tree
enables the USB 2.0 host and describes the shared GPIO127 supplies,
the GPIO155 pull-up and the GPIO83 interrupt.

On a Xiaomi Mi Pad 5 Pro running a 7.3 kernel, input appears only
while the cover is attached, the on-screen keyboard returns after
removal, and holding Shift across removal does not leave the modifier
stuck. System suspend of the MCU was not tested.

OpenAI Codex helped draft the commit messages, the HID driver, the
onboard USB device match, the MCU binding and the board DTS. The HID
work used USB reports captured from the MCU. The binding example was
checked with dt-schema.


Jianfeng Liu (4):
  dt-bindings: usb: describe the Xiaomi Elish keyboard MCU
  usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard MCU support
  HID: add support for the Xiaomi Elish detachable keyboard
  arm64: dts: qcom: sm8250-elish: describe the board keyboard MCU

 .../usb/xiaomi,elish-keyboard-mcu.yaml        |  69 +++
 MAINTAINERS                                   |   8 +
 .../dts/qcom/sm8250-xiaomi-elish-common.dtsi  |  69 +++
 drivers/hid/Kconfig                           |  12 +
 drivers/hid/Makefile                          |   1 +
 drivers/hid/hid-ids.h                         |   3 +
 drivers/hid/hid-quirks.c                      |   3 +
 drivers/hid/hid-xiaomi-elish.c                | 564 ++++++++++++++++++
 drivers/hid/hid-xiaomi-elish.h                | 104 ++++
 drivers/usb/misc/onboard_usb_dev.c            |   2 +
 drivers/usb/misc/onboard_usb_dev.h            |   6 +
 11 files changed, 841 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
 create mode 100644 drivers/hid/hid-xiaomi-elish.c
 create mode 100644 drivers/hid/hid-xiaomi-elish.h

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
branch: elish-keyboard-20261207

-- 
2.47.3

