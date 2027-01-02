Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883592;
	b=RM8qmeuNwh+nNLOoOyn4GavCkEtoWD59uE37uXYehx5Z75peWCISZqw9GhhKPQx2bt3+
	 ny7abF70jqRXvQ7C+lk8TMyJmej49Du+rznJMn9SlmVwMnLghufyCtIPAAs4KuXJtDOu6
	 HHbyZL0uIEdUfDIr2jJuN0QfGen+u0/9J4+ByI0Oo5hk7m+bJmIWvU7U/XYECtFOtpJ9h
	 BTvKTRv+99YDJQqcqml0LXiBauyiPitZJ+46EwTBm6JsBQroGsWel9r1kr/1qZLery7hD
	 Dm9ujJh4M0utIOvlbtiBdqgAvj+EvfGcVfbOp3Nc41GgXRYeVMYUKfwpDM9eHUmb15Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=5mQ4p/cSlp4SEUM0Qw+tEk0Eya1tlUqUkmeOw2AKk7Q=;
	b=wSE78yqDbtoz38QPH85OP6qOHBJoOMquUw1SnOE4UbPNlggZxXTCYP0bpohGtZt84G+m
	 sPKKnPodW3/P/Hc44JTyg5Rb8qg3GrvviV2CXJGGhmLmh+6GKOfciYJiOPuMdtINe8JGc
	 SXKl+apXXwEsadf1RHu+zSVqyTl1wQVs7Y14EXNAweNYyEcjND+GUo70yg2WE35uUX9iY
	 h9T6+ZXaLFufVcHZnAa74KkYU04tJNzhk6XNxXcN8VyK5llE0Czs9I45uUi/etAniKDDd
	 m5bw9qJbfoBXR5MUhi3TGT2iKiEU6Owz0XetWc9JxeVQqQBe69NjVdebQCImRfkiYFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KA0lT82d;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7117C606A683
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 09:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7117C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KA0lT82d
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so83821895e9.1
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 01:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883590; x=1799488390; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5mQ4p/cSlp4SEUM0Qw+tEk0Eya1tlUqUkmeOw2AKk7Q=;
        b=KA0lT82dlcbS2X7AdvLJ/wppREU+Mf0SmikjzdtVOP1iB1fA0UTG/LG8QZD0TsJxWI
         ynu9571KEiVCi+HopGIcM585FapcnPqARFbhbL49L/r7H+RAmYqg3AH1cPnXSM9r+cGX
         C2RoR5Vk9dlr8E3GEawqDcX05qtqyuW3/7on7GwXT0WoAsH1bclZyqWxDhH9grH+sq62
         6kE1dJ31aj/mmOAsUheyvTxTwIWYquLm9KkDvv776NDe/PBtGV+y1gAHeDN8v9BEr7BU
         zvrJUYU0ZuzXGwq7JsjBJxten/Z055UYRt1olbfETdZ+pzfFBkwBY/Mif6I3eVxk++8p
         ijJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883590; x=1799488390;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5mQ4p/cSlp4SEUM0Qw+tEk0Eya1tlUqUkmeOw2AKk7Q=;
        b=Zcpy9HcDJjEhv9QLydkklnYaGRWgv+0CitCYhC3LthrctQaY39RfIE6XUJF0rFEMg3
         f/Df5eEfcReueYEC+WiilLrdJcYJ0On9oQkev7HPkpPeiGueGB6nqJ0eZ8MOi6vGy00r
         YtFZQ8rHfMv8nc/NGqavWAT0WA3yWvemDkezf5C7d2tNCyMnjaQLVsG+2mlOJWhHViOe
         R1LxzKRYyoPMsDMUmHRxZwZ7xHaN6dJYM20X29G6YHR+1aUWTN/30G7mbjFjcnyD3qKI
         5uObzS95NC+vHdiReXrsu5MGrRnHGDsITN9mSve9CSnUT2MGg35A7WMjhjhwQAuRo29F
         O4ug==
X-Forwarded-Encrypted: i=1; AL+hErGK8zogQBMv5JS5qjj4qUH5BzrlBM98OsRc3xnv8gGNLuLi0LQOu4mDFGPl9h/nbeMI5RFdqHzSG/5G@vger.kernel.org
X-Gm-Message-State: AB4q+uFGELQYx7R0C54QJwYmywlI/tlOmBMKJLeygld9DFdU425unW+2
	sZe4Nb0aD9c1FOLgI0oUkBjgj2xXIFOygE3ArYODNiCrovbTftKVYjf4
X-Gm-Gg: AZFdTZe34Fj4tQolYpSnrgwAi8es7P6ATI3SaaG/fDS+33eOY3e/SriH5oLErxfPZiz
	CevK1S2FZJ1qXQXjaiRoXmslOQaixjxXPagqwVw9FLaWlDLP4WwZLzrb9kKgFatO2m8f6cGmh7F
	f6+mraxzfK3nJ6IdipJm7MUNPDO8Jzf8Iwv08s3Pyve9OYas9i7MZJdtcAmlYeuq82Gz9dIaj/b
	iJ6S9QHePhsM4CRJge5YVYEuBrwBkPLUIEZIKOHFuzoZ3OH6IOOjq7yF8bNdBPbuFJPv/CglSYT
	19kn8Un9HQhHJifRQOGESWox6cXn92w3zR2Cwh9HqQdNnPARV6GLDQczjsGqmTImxSjBMlMr04m
	Zfevd7shyjLs4IS+dmaiAS2hRxXhiYEyqzqk1RUsvmDJlygm71eUoUz0w14oKxLs7YcguiU/pKa
	+CBa1sE8m0dfLVR4RpOrvY2/q61l6TELMMct1/MN1n5IWlRGnF9KsMSHKm5WTsJOhmrRYxVrzuP
	BwOkDT5YTvOzg26x1q29pXXh3rJqD+wADkNQYWsQXUBDM5zx8LBWcg3NUKhcEtZQdWNiDHS0Mwo
	d21xXplNZ/Hjkwfiu0b7a/hDqJJYbO2UATExex9Z0+acveJOpG1X//asjLzM
X-Received: by 2002:a05:600c:3111:b0:4bf:4458:fe7f with SMTP id 5b1f17b1804b1-4bf4459027dmr147348145e9.3.1798883589554;
        Sat, 02 Jan 2027 01:53:09 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.51.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:09 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Subject: [PATCH v3 0/6] ZTE zx297520v3 USB support
Date: Sat, 02 Jan 2027 12:51:26 +0300
Message-Id: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02Oyw7CIBREf6VhLQYuxT5W/odxAXi1GNsq0KZq+
 u8iNepykjln5kk8Ooue1NmTOBytt30Xg1hlxDSqOyG1h5gJMNhwzgv6mKAavKZGqIopLSshcxL
 bV4dHOyXTbr9kP+gzmvDGPw2HtyFOhKVGtPJITd+2NtRZh1OgaQY4J29FY33o3T19G3kilhvAv
 jdGThnVLBcCZImS6+2pVfayjtbkGOHHAcCPg8hBrgsoi9wIlP/cPM8vNCJ6iRkBAAA=
X-Change-ID: 20261117-zx29usb-c3a90ab59354
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5510;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=wR/FVaVxlxDH786yo8CJXTvR9zWjpozuFX7dATiNliQ=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMiwFgnnoJg4IRN9ahumCqJH+xy4EMiYgAvMj
 U201szxrMeJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjIsBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiJICBAAozGkMEcJP6hQqNFcuP3XDC26njE7NGs
 HUHZGStpaDZmycz7FSqfaEf2naOSPZT2njT2fkk/EsznA1fJvankHK79WNx/zsYr+fhR9DFJHzM
 CCBgafdlO2NXop82nkHBGqm7++/SjTJGb9teJpb9+fDFJUhTHZVlG+wVmFSSBEm4oO6ECmuGSYy
 rYQtXIJWVBoChBt9jO8rEIIN0fOhYstuQjtPBR0ZR0UPKEew/oqwSATmh59qR8DYRNWSpG3klv0
 Ydp3S3XdZcYOFiYs7Nf38rchZOts1I8+WNcEf85jvwwhIeKReSg82iuCMMCd/Ng7HAce7J4GAfV
 6K9SpHiZULpXzQ8IaasV87ezTbVoUlc4vcveChbpn994WsbufIBo2LycZB+i7sgU5eeNMJh/DYx
 xEpA6jflYkd0Vp7Ir1EHavw730oLxJxdw9ztWbATkBPEj+TWIKSy7/RviR9TKsilXEJUjEm3gth
 2wazKg6l602QXyxlHpuaD8QSCYIQXXbArQIPFkPcO2mlUMygV7aI3VjwV+Nt4SNPQQLtUnnNbd4
 bVx7skMHh5pOT15d8aEMT170/sm3DmmGDg8hEDoLLoVISKrGTVUrH7GDfWh66f8ifsFJpVvP3PV
 jUyJ2ayo+1jvB65Ur6Ub226uiwTy7MYl2P3NDvH3LxhA2mz4UL1w=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

Hi,

This series expands the device tree and drivers for the zx297520v3 board
enough to enable the DWC2 USB controller found on this board.

The individual patches contain a description of what they do and the 
rationale for design decisions. Here is a quick overview:

Patch 1: DT bindings for the node containing the necessary power controls
Patch 2: The power domain driver
Patch 3: A minimal USB PHY driver
Patch 4: Add a specific .compatible for the board's dwc2 controller
Patch 5, 6: Link it together in the DTS

Dependencies: The DTS patches (5, 6) depend on the DT binding patches
(1, 4). The drivers (2, 3) are build time independent, but won't do much
without the declarations in the DT.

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
Changes in v3 (All Sashiko):
- Drop the MFD device for now. It will be needed later when the reset
driver for the Ethernet PHY is added.
- Give the dwc2 node a specific .compatible in addition to the fallback
one. No quirks are known at this point, so the driver will just use the
fallback.
- Unused dev member in the pmdomain driver removed
- device_node_to_regmap instead of syscon_node_to_regmap in the phy
driver
- Enable the USB controller in board specific DTS files instead of
globally. Sashiko suggested that, and after running into some more clues
about what ZTE intended to do with the HSIC controller, I think that's a
reasonable thing to do.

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
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: mfd@lists.linux.dev
Cc: linux-pm@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: linux-usb@vger.kernel.org

---
Stefan Dösinger (6):
      dt-bindings: soc: zte: Document zx297520v3 socsys controller
      pmdomain: zte: Add a zx297520v3 power domain driver
      phy: zte: Add a zx29 USB PHY driver.
      dt-bindings: usb: dwc2: Add ZTE zx297520v3 usb
      ARM: dts: zte: Declare nodes to enable the board's dwc2 controller
      ARM: dts: zte: Declare the HSIC controller node

 .../bindings/soc/zte/zte,zx297520v3-socsys.yaml    | 100 ++++++++
 Documentation/devicetree/bindings/usb/dwc2.yaml    |   3 +
 MAINTAINERS                                        |   4 +
 arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts |   4 +
 arch/arm/boot/dts/zte/zx297520v3.dtsi              |  48 ++++
 drivers/phy/Kconfig                                |  12 +
 drivers/phy/Makefile                               |   1 +
 drivers/phy/phy-zx29-usb.c                         | 183 ++++++++++++++
 drivers/pmdomain/Kconfig                           |   1 +
 drivers/pmdomain/Makefile                          |   1 +
 drivers/pmdomain/zte/Kconfig                       |  17 ++
 drivers/pmdomain/zte/Makefile                      |   2 +
 drivers/pmdomain/zte/zx297520v3-pm-domain.c        | 269 +++++++++++++++++++++
 include/dt-bindings/power/zte,zx297520v3-socsys.h  |  11 +
 include/dt-bindings/reset/zte,zx297520v3-reset.h   |   2 +
 15 files changed, 658 insertions(+)
---
base-commit: aa03f4a2a38462d1f5efdf1b47f7b68b70388459
change-id: 20261117-zx29usb-c3a90ab59354

Best regards,
--  
Stefan Dösinger <stefandoesinger@gmail.com>

