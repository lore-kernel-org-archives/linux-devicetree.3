Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889879;
	b=eSvuYtWRfqVgQ1qS9Zy+JHivVbWUhOcmqJ1i0wTKYByHKUMyBBPy+pRGLf9hH5TKsSJv
	 MA4fBoi8NgOR4oVzlKrgXxJuA1oO5ex64PGJfwb7Rr3w3itSx+cqYSLqyfd2Aip8COVKO
	 uTfubrN7B67oeVtLcC9JLcTKiNWQjHuAL6KXbw1ErWqLw7bSKQZiIgU2IbyslQUhnv3Yz
	 ZvrsfvOk29OtArqZ2+cqCJAnRie5/LpjtWz2VD3FPPaNv+OybhUoUDKQvK7yiXM3yet5H
	 HimrGP7/dG0uoiUUYfzkBNLPSsxc8aSvm1mEVRUeEF0GHtlxru6rERYnCr8tHyP1moQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3VTrh83UmCZYwVyf4K+V9JFlej6i1jSA22ZZXKnTu3w=;
	b=jcrWt9ypQ5ioQiSgwc/tZx0NoR6PPhGwWgKITUmFPVQZA1U1HOk5RTuoYrFAro6AksiA
	 TZa2hUguz9CSMJcDMFeZEY5TZaeODeOZOn11QqJB8H4/q4ECyjYxNQ7i1Jy78nGSsfR2h
	 xYDhlId59zr0s/oFfwJgfEsx8ykIYAcYOnxv5bEXluicsD8Y7jKGeOvuZzLp3hUqPN0Wj
	 S9e7WXCYkILq7uLsECY/NgDA0nQLr2sKW87hyW790mY4tNZiyPYMOEAtsPRBjviutQ3Cq
	 UIyyzyqPZv5uADmlaiAy2bfpyhMLiUEC7Bg+uaPSj69A6tPeSDxu2YWR/S5AAXXIb0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CVLichwM;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D26E1606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 21:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D26E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CVLichwM
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so234577c88.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889878; x=1798494678; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3VTrh83UmCZYwVyf4K+V9JFlej6i1jSA22ZZXKnTu3w=;
        b=CVLichwMElZ7o+BmMIiTDVRVvPq4gs6ggws1PWCrBQ18Rx8/9kNjTIkcrMFksazc0X
         YHkZ/dwEmfDW36dXG/sBQpWzX66Osk0afJ84qdfgs9zOCKvWo3GFJkloeyuo0dO4lLef
         jef9Nv8mIENP3ZkV+8Wx87hzEfJ++GkT/tqO5Ej8NsFOgi3jllAmPyVLQWpDVHnnSn0u
         rD5SqLoGc1BdOnElYb5be/OBD3Nrq+QpocmlOPRJELEFKHm4NGE5KCm9J6dQHiuxWjTA
         CzckufJ00sM+b6OhGq/KmpCcJK4tEbrjlEiEhGXdOQp87X9nEUr4YD6ZDVCkYpyZDtIe
         euCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889878; x=1798494678;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3VTrh83UmCZYwVyf4K+V9JFlej6i1jSA22ZZXKnTu3w=;
        b=vFWCfoNPiIDVLP8CQQr7Xor4BJqKsq/3ZqNirzpCL69Z5mPxtZ0aeipN1ozXKcQQUs
         FvAyLaFLzMLYAgmFrb5YjxzaF0zQQhXmWA83gwUf5++veEzcc410hgHl4EgPZmikPrv5
         EsrKP2V/Zuz/pWA/FNZtcWyGCdGya8W0STphfb9DQc+YZEQ4juuE1OQDsM1jjAktDpEY
         EmUZhkfsuwodjGoKHqBdoDeN1DoY5BFuDZR91Ep+EsS9ll8K/FzKtNatliQM6q51QEFh
         2PTgMJ7VqahVrdYkx0x3Dp6zgt+R67CFnk5c5gYNcPoTr15XAatOC5wJCyPgWE1Og3Uz
         +ykA==
X-Forwarded-Encrypted: i=1; AL+hErFlSgDGUchYvBek6rW9ZiOq/oOc7JO1gSOwuucnItXTRV/LbHCXvkBt8agvb5xCBCvvghDVq3EEJfGG@vger.kernel.org
X-Gm-Message-State: AB4q+uHdYNMl5abcF4g8Do5IaYwPuBxjQZ2aWcUtFvtuaojrgWtRyEfn
	jq7a0G3lT5vVVf+cF0nyQ8JfxhYbUVV0OA5DLL61H5M8Ut3GNOpCzEZN
X-Gm-Gg: AZFdTZfWpawTFlHV0KrQWPUVLyCiwJX202A4xHujI9zD+8Vb7m4roaP4Fv3878kGYLL
	PaCUB7p17wk1Cn/thuUYdnXdM24G3jnv1LO7id5QUjUAUh3pQ8fOpn6sUxz+Q/GlDMxwBjoy2FU
	vvIqS8qSW4LzPFn6p2ki0yfyqwif5+2tffrlXK/Twq6/cU4h5PxQ4yGIAFzsc9mmCW/u3n2LNJx
	7mfwV50hHZHfksRv3oFfHrddSRN7NpLJ6MU70+fR/lv1rsaokDJ/hFZile0XRB2LoiDGceujlNj
	SQ5cdkcnN78eOUQKeUTmkubXor+yMAHDV8I7ioTB7fraYTE5Tu9CnI+4MAHlhiK2X0J31FbL7dj
	grD0tMINVzZrKz5YHWCaW9BAfjSV4PQMCegFy755KM0f3/RnWqbtOaOftAKUAWcdRzl0si/11IA
	LyN3n8OCXXc2quIo8yh7HkQg+ObCum/+knVGXspBJL7ej2OjrNR1glV+O5adJh5gSZTlK8rgqGQ
	fJAIVK4SWGwZEW+Cy7BXTjf144suLEgJfD0RzrmdkiRl8nAy+ogLSeb241HtQkqJ4ukmnYcyyGJ
	RUDg2wGN60xmuD6gPbQKxTGlDYqJGZpJabuQ/TDAEG4t0rhkIptK/x7d4RRu
X-Received: by 2002:a05:7300:8c14:b0:386:a70b:75dc with SMTP id 5a478bee46e88-38a9a32f316mr12040616eec.11.1797889877681;
        Mon, 21 Dec 2026 13:51:17 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.51.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:51:17 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Subject: [PATCH v2 0/6] ZTE zx297520v3 USB support
Date: Tue, 22 Dec 2026 00:50:00 +0300
Message-Id: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2OSw6CMBRFt0Le2Jp+qAoj92EYtPUJNQLaFoIS9
 m4pxuFJzv3M4NFZ9FBmMzgcrbd9F4HvMjCN6mok9hoZOOUHxtiRfCZeDF4TI1RBlZaFkDlE++n
 wZqfUdKk29oO+owlr/Gc4fA1xImwaaOWRmL5tbSizDqdA0gxnDNaKxvrQu3f6NrKU2G5w+r8xM
 kKJprkQXJ5QMn2uW2Uf+9gK1bIsX6bTdTzhAAAA
X-Change-ID: 20261117-zx29usb-c3a90ab59354
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4794;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=5yEiep95rXa5Lf572xtHF5BYSuf9gvmMHO6F4Pium4c=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8c8IS5190iKFKpg57f1T2T0xl0W+Ux5vNdz
 a9Wi7pnmE+JAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiLNaxAAm11yP9Z02DS8BjxgitVqP243vX0VtYo
 Ca8QZA+XwAzAVB17n767v0TAVsUxrZU0FP6OmDZHQHIDENHrpW/W+dzKxjULCgsnYuq1IdfMLYI
 7oXVWoriZ1eIDAddeOvnA931Q0FLnOIHSnNQLvMtiK421VX98x8rS8MdPFBK+flJBXLAzIZgM+u
 T6fl/AyzhWLMc2gk4Xzem6dJSQrBcib3DXY8O2HUXhtP1gnCMFPmM2HvnALCPq3Cl/fPIYR17tP
 6ZwqNG+5nA1lNH/JezslM0wc2WaZrV4w8cf7/9AYNshE69zAb1pyszJAFuB2YQL6rR59MVBbzQn
 NIBtfb8yP9z3JbTVHo+q+SKZ76AeN2XZPHMxcF91q6kRCg32P97SmyHV70xBhJk3DAeQhIy5PfJ
 X6L31cT3dUpGUpfJ2d3kS+dCfMvcFCohcDVrkAKkAohTh8GnPz49smmDNMd4K9kG6+M4NkVCrHQ
 oDmXb/TrKyZJagg3Fg30hlnLdznxwRO0I2ABsGwnUTandULdCmmj7iR4dmfBsCcRwz3LrMgWkuV
 qDEqxq2yKtN0H0GMjJNM/1i57pai+SiW3JBv8ar6o3linLUxyeFRlPACIOdJIgh4s76j1xy8vvk
 c0Ld2fM+XzvfCDDGLTN3vW5EfZ1shXlyf4+ejMwNxk6R/A2txczc=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

Hi,

This series expands the device tree and drivers for the zx297520v3 board
enough to enable the DWC2 USB controller found on this board. This
series depends on the zx29clk MFD driver that has been accepted into the 
MFD tree, but not yet merged into linux-next.

The individual patches contain a description of what they do and the 
rationale for design decisions. Here is a quick overview:

Patch 1: DT bindings for the node containing the necessary power controls
Patch 2: Add the socsys node to the MFD driver
Patch 3: The power domain driver
Patch 4: A minimal USB PHY driver
Patch 5, 6: Link it together in the DTS

Dependencies: 1-4-5 depend on each other at build / DTS validation time.
2, 3, 4 are build time independent but need their previous patches to be 
enabled at runtime.

The MAINTAINERS additions are going to cause issues though. Once the 
patches have been reviewed I can either take them out or create an 
immutable branch.

The open questions:

1) How much documentation is appropriate in the binding .yaml?

I want to document the identified registers *somewhere*, and since the 
yaml lives in Documentation/ I put it there. I do understand though if 
the Linux kernel doesn't want to be a backup SoC datasheet.

2) Power domain vs reset:

The pm domain controller has a reset, isolation and power register for 
each of the 5 (maybe more) devices it controls. My binding links them 
together into #power-domain-cells.

To start up the GSM controller, its driver will have to assert and 
deassert the reset. The GSM controller (Derived from an Infineon 
PMB8877) has a self-arming watchdog and after 2.5 ms it stops 
responding. With the power domain it is somewhat awkward:

devm_pm_runtime_set_active_enabled()
pm_runtime_get_noresume()
pm_runtime_put_sync_suspend()
pm_runtime_resume_and_get()

And hope nothing else is holding the device and that runtime PM is 
actually compiled into the kernel.

Life would be easier if I expose the GSM reset bits as #reset-cells. 
Otoh, I'd prefer not to do that for USB, as USB already has 3 different 
reset controls already and adding another is awkward. I could of course 
also hide the USB reset and expose the GSM resets.

For now I postponed the issue and don't add GSM related controls to the 
bindings at all.

---
Changes in v2:
- Fixed issues pointed out by Sashiko
- Removed the reset mfd child from the socsys MFD_CELLS list for now, 
I'll add it when submitting the relevant consumers
- Removed manual devlink to pmdomain consumers

To: Stefan Dösinger <stefandoesinger@gmail.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Philipp Zabel <p.zabel@pengutronix.de>
To: Lee Jones <lee@kernel.org>
To: Ulf Hansson <ulfh@kernel.org>
To: Vinod Koul <vkoul@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: mfd@lists.linux.dev
Cc: linux-pm@vger.kernel.org
Cc: linux-phy@lists.infradead.org

---
Stefan Dösinger (6):
      dt-bindings: soc: zte: Document zx297520v3 socsys controller
      mfd: zx297520v3: Add socsys to the mfd host driver
      pmdomain: zte: Add a zx297520v3 power domain driver
      phy: zte: Add a zx29 USB PHY driver.
      ARM: dts: zte: Declare nodes to enable the board's dwc2 controller
      ARM: dts: zte: Declare the HSIC controller node

 .../bindings/soc/zte/zte,zx297520v3-socsys.yaml    | 100 ++++++++
 MAINTAINERS                                        |   4 +
 arch/arm/boot/dts/zte/zx297520v3.dtsi              |  42 ++++
 drivers/mfd/zte-zx297520v3-crm.c                   |  11 +
 drivers/phy/Kconfig                                |  11 +
 drivers/phy/Makefile                               |   1 +
 drivers/phy/phy-zx29-usb.c                         | 183 ++++++++++++++
 drivers/pmdomain/Kconfig                           |   1 +
 drivers/pmdomain/Makefile                          |   1 +
 drivers/pmdomain/zte/Kconfig                       |  15 ++
 drivers/pmdomain/zte/Makefile                      |   2 +
 drivers/pmdomain/zte/zx297520v3-pm-domain.c        | 273 +++++++++++++++++++++
 include/dt-bindings/power/zte,zx297520v3-socsys.h  |  11 +
 include/dt-bindings/reset/zte,zx297520v3-reset.h   |   2 +
 14 files changed, 657 insertions(+)
---
base-commit: aa03f4a2a38462d1f5efdf1b47f7b68b70388459
change-id: 20261117-zx29usb-c3a90ab59354

Best regards,
--  
Stefan Dösinger <stefandoesinger@gmail.com>

