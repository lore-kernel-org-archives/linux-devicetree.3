Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495753;
	b=dvh9DeC68sW0s9uZEzQtWBwSrVV4AWe4mv6EXr4chHc5N9MGa7VpXK96dq0c/teJ2emm
	 ODDcg6qysXRSE35T2PFbmsQIbT3l0lNXGZ0045PkmJ2A54XWKxtNkePbIs9NW9M6xIQ40
	 No25WyGcCWalBLP1IpKrWgew82YB0ucVxv/GrNUVOrvifHw4HMI0PJaaIc4eHIdPzfwqd
	 o3aIt9eshUxskPJYuPVlaU7cvEl/EIwzFBWRZUkccpLK/1pcEzncVa8pXP6+XD3Qn3blx
	 DlAmCBmS57kFydHG28YCTS2ni39Ox6LjBW7l8Fpyy3W73P3U9D0n2cAHkw9Tt+In3Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RS1WFRJBHMn30Cl/m/Ygwfm8NbN+QjxW8NhD1Qz9OBc=;
	b=HP/uouNGga8qJQCebn1LM33fCEsErSgZ5sDKBuR3UJqdCcQNXegEKaX2LNelbnpufKdj
	 bm821II7XehjlUlGsfmaMoTrxixJZ1UfD54jcIyIkpfjnfleE6C/mAGcDJ9tgKTvz8cY4
	 3nijCLZ88ZmR1FmXhnCrOkf6DSElyPyKe04hEiuKHdfhb2Eyt+ig5UYYTZu6R6XWcnCO/
	 SOtqLQLr68IcZnNgAF+kpLwgarAA6JsVG3Scb7g9kZQPjI6TS0YG9DnrR/PxR2Ktzzuc3
	 m1VcPlic06ZChqQxF8Ug6uLkEKgawd9sjiGsJoC8V8xx+H53HoBK0RImiQBEEp6PNQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wyTVs+IM;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75DF8606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75DF8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wyTVs+IM
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f058e2520fso21041b3a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495752; x=1798100552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RS1WFRJBHMn30Cl/m/Ygwfm8NbN+QjxW8NhD1Qz9OBc=;
        b=wyTVs+IMrKmmBxlSyjziRkaiEiRyXpOERmRGSVkpli49cLz6TNhtvKHVxYr4CgQ6qw
         LAQ2QfQLgkJi2iOuWdoB3zcAEu0TcvOsnUzMVHgy+a0DarUrSBH6wJH+45PAeOSmkREc
         1SCC8Afr7WbFSVqzc/fi1gsHMa8SctX9bD4vA9zD3fqlFAEFGHEo4JNDd8PFbqRZMoWO
         1moMGqo/hnUViBReUcjZ+7JlM0UHqprdDZSL9uN7F/VEicIwbHe8Aj4tdCSOdiG0nlNB
         0ZE5/Tx4nvYIvclxnJvFwYvEDSzW570Vdn5kgTp5HOYk3vBEtaMzNlpDhLnENgLziZIX
         in7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495752; x=1798100552;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RS1WFRJBHMn30Cl/m/Ygwfm8NbN+QjxW8NhD1Qz9OBc=;
        b=2rIJtZmpu8CgRow5qTlml4LIrJ5QvIP/0a4n0kQR4gG/Ft0xmVda39cZsPahJepgx2
         2VJ+pM5g1Nz7VJ7mArHTvjJkYv0APN6OLlFWPY2mcKx5EtHt5xxscIDZASfC25EbJ9Cn
         fR4Ljjywhp3LhQONoEcbE9CfrGXCZclwiEt8Byf3S5oSBLw8Dmxgv4IoGNgnHf/+Lcn6
         ZmpvhS4C8pWC6KNQNrb16/Z1q8GAcJXSNlmFub6z+6tKxl5xceJgmHDchyh1L/UNNk2T
         3yuJ2mybrE6TT06Mxdf4n4YR3/my7m4xeb3Isf+cRy2fb3NZdnXW7EfOdS3jY9ZiFW0U
         33fQ==
X-Forwarded-Encrypted: i=1; AL+hErFEmZHVWCBWU7BkoetelvGSRsI1OPh0wrQ+V3iXn6j0eLyFv8TdiV5B83bOkke5g36RV3631xfGZuCS@vger.kernel.org
X-Gm-Message-State: AB4q+uGQMPwgRbs5i6Tc336uUdnQOxFdzem1PfMOfBxpyqbAJW0QWkuF
	7IpXE2+kkCswZUNyTAh36GMVT0Zo3WKs6AQfP51/NYwynRDaVpjMF+4Q
X-Gm-Gg: AZFdTZc633VCXaS5ItaGP0OqDYrk6NfTXKUO9EHND+3zn1dscwRqFyUJieVJJmf9YDf
	DXYGsb4iGx6hUdFKkNpzqDl5rk0oJxULIzO+zKuJLe8ixfIsSe+e8dRC9kr6iJYi8IUJbyfREm4
	kMAqVnZC8/wOe+TaDLzOlwi+GYwGc6psEiGZHT9SeJN2QkWstq6JM/qs7NHXW/FwztRPQTzQUy3
	YwPdfySgKxp9qDowqh5CPrSH2gfDgVYPgAqbkYOZMdLcfcZWThzqIF1qTpYKiVZzpPnN9JvMxIx
	CgzZATUhbwjrzPCZEH1RKqfsUdz3+xlGUpHg5s5WJWDxZtTlj8X8dMjI22MRDCD8kWkFtLvJ599
	1otC1bWD41DK+2JTzAshnZ6dOpQRb2yH+yTm754WnJnSfAsKAhoz1qcOIfgfsO8y7NXIlWCYVKT
	bXGC94q070GTS0YZh3GZrdC2Uyr3OkFImZ3LOOYqqUVc4qz+02H3qzxuncwAe6z3kPZiRxS2OR7
	loLm0zeOzsPbUyZXs7GWif93KIyC0+TjsQARjuYXjqx0xp9ig1lGITtPPhDNn1RIoCN4sH7T1O+
	5vxhPm5JjT4H/YgrPic5gs2fpgUw5Em2S3OA2nEsBmOxTGmYdK0rcw==
X-Received: by 2002:a05:6a00:c2c2:10b0:8f1:a677:decf with SMTP id d2e1a72fcca58-8f20bd0c28dmr1110751b3a.0.1797495751782;
        Thu, 17 Dec 2026 00:22:31 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b07:b1e0::a60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c3esm7417094b3a.11.2026.12.17.00.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:22:31 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	fshao@chromium.org,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Alexander Sowarka <alexander.sowarka@linaro.org>,
	Alexey Charkov <alchark@flipper.net>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Kaehlcke <mka@chromium.org>,
	Rob Herring <robh@kernel.org>,
	Rudi Heitbaum <rudi@heitbaum.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] usb: support the Xiaomi Elish onboard keyboard MCU
Date: Thu, 17 Dec 2026 16:21:55 +0800
Message-ID: <20261217082218.451648-1-liujianfeng1994@gmail.com>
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

The Xiaomi Mi Pad 5 Pro keyboard cover connects through an onboard
Nanosic WN8031F MCU. This series describes the USB device and its
supplies and registers it with onboard_usb_dev. The board DTS will
be posted independently. The functional HID driver is a separate
submission and matches the enumerated device by USB ID.

The duplicate pinctrl ownership reported for the v1 board DTS will
be handled before the board enables the MCU node with pinctrl.

v1: https://lore.kernel.org/r/20261210025628.3190701-1-liujianfeng1994@gmail.com

OpenAI Codex helped revise the binding, USB match and changelog in
response to the v1 review.

Changes in v2:
- Identify the Nanosic WN8031F MCU.
- Use common pinctrl properties, order interrupts after reg, and simplify
  the example.
- Name the USB vendor constant for Nanosic, per Fei Shao.
- Split the board DTS and the functional HID driver from the USB series.

Jianfeng Liu (2):
  dt-bindings: usb: describe the Xiaomi Elish keyboard MCU
  usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard MCU support

 .../usb/xiaomi,elish-keyboard-mcu.yaml        | 55 +++++++++++++++++++
 drivers/usb/misc/onboard_usb_dev.c            |  2 +
 drivers/usb/misc/onboard_usb_dev.h            |  6 ++
 3 files changed, 63 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
branch: elish-keyboard-usb-v2-20261216

-- 
2.47.3

