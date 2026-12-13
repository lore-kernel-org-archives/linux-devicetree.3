Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797194335;
	b=K8NBeZmaIHsXaWlZPQr2uCQH0jFJT5EzJbJzWRRhXlfRDpYZN4m5p6v0BUUS5vxrX7Wg
	 ctONO18y0u6tOkUSXvYmfOvBflXwgbnnmoj3Kx09kKxf0x3t5Ay9uxi/cAgGeTK5+c7bk
	 xA3Y9tsmO9+GPLJ9unby7v2ke6fziOrnRb7F3rY3aNTc5Cv2e1fpF1pvyd+wTvwRoFxlf
	 3nuxrjnNRtragd4ycaY9cGMRdymDipH0FY+qzxJkWAq06W5R1dWS1iFICwMl96bQlye/P
	 u3xsVI1/ry82f0XWk4tAbYE4wCACXsS4XPpnB+/AkvO0+WwoMGAHL62CXjoOvsg6M7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YhbDHRcbhN7huWM+BdmZCtRNQCxhuQqX9PzmUgaSADI=;
	b=dA5qG5r/Hb1Bah3lAaW1zFiLn1sfWke8haUYk/RNwEvXv+Pc/uEBspcGYJrW1XEJXCFC
	 q5ygwrH4P+XQ5/5zysL3qec7Ifd59cYyb9cn+zAS9PF8zQLtPuzAOzSHBFgMQS8ooGPWQ
	 ydSjarb31ZBNPZ1DIxMB0F708WB02wO8T3HDnOjdx+48VKp2j1BPnbiX0uQzlIlItEkg5
	 6IQC3xwKdKM0BnBZRA3mrXv4dPibuY8ILYEHjP2222rG2zri4JI7B6OxoRnlGwg53OdtP
	 eDZpYFNaExRAapBDqUUa0elAMqu+44CHMyi9lQuXboaF3i8uS4lDGcK+hzjA7EPzvxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSHXQaEl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2820606A32D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 20:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2820606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSHXQaEl
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4d113bb814eso2354222fac.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 12:38:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797194333; cv=none;
        d=google.com; s=arc-20260327;
        b=GUBnk7QFKrq3rkvjjgCH3hQ26Utgjfbkd4C8d371hcS90RWtQcSStczIfFsjbHG5LS
         IFUhgp1xFfe2xnAeg7XRhr8JXyuMoJJEbEsuuwptdoGGrM29cJUqc7Smr2SEcjbyaAE6
         PNHvhgyc1xyrFaKzjoj1E1/0NwleJL/0qQ2/6J8XBxpN9+Ngabq1iH50JMSkxNYMXrqf
         OMog/5q6Ga8fqcwr97ZA+g8hNVY5VYqg5TDFDBLetbILyP4CLn6VeVrVWiq83tAvPt2A
         /KdBlZRxanUyYgsHDCe+vOokUdQH9xEyNuEKq3ncmyPdYGEJTl9K/gPFS8CJs/7iaipn
         xq9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YhbDHRcbhN7huWM+BdmZCtRNQCxhuQqX9PzmUgaSADI=;
        fh=EAcKvQZy54rJeBQz6JieKyFYy87I0jP8o2CeKO/lksw=;
        b=EuMOulEcCtpVyXMM8zAccHOfWk1icYH7gr6X8o4ExPmAgS7g5Pc7VmZHlaNhQq+0rE
         k27Km3nN3b5CGl1sXk+h8pzamJKDAmyWgZCbt0tD3FqYUdcKm1NF1ngkx8Uf6s7q2Wp8
         ld9/d21M1nVQ3R2eh8OD0U1c4zTnalBGhSyuiQ0/M9xHKzSlCrRfzO4Q+kuv/BsZlVZw
         diHx5sjpmOtYqb2WUpTrFmQh3VJRRkIDUsucL5ikMb1gK9oXVo3j7Htuk3HXPgkI8u7a
         XB6EW1fMBLwK7uDdAUfSle+uc1/PiUuQVqk3tqNtLN7d0uPaXv6hIJd8HYqwDoAr3s30
         WRKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797194333; x=1797799133; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YhbDHRcbhN7huWM+BdmZCtRNQCxhuQqX9PzmUgaSADI=;
        b=qSHXQaElnOarYLJFuXsAViFfvHr1UsBOM0ayce+uhtzQUlnVefcBNpbv6wNITDANDs
         qTddYV1USJykitST1F9CKAYu1CGUa4gryItEPcB8V9AEcfGywK/o80CnBllI6mK8yBkI
         uiz+Rk9baPutFmsKmgpxPjx15eq4aVAXQY9dj0vWcH6KZMnURiZfjdw94Z/X/SjC2u73
         FxTXU0gG17ZPCfzTuro26qgD/Zvyh/QUW/4qoXRS8wcWNfphD3i+Qw7aoLsJBbUjca0i
         +VXNtpAaxHWazItzx3mUzmfs66BfxqMYFqwh4KlSZGA7VtMk4/ibRUNQtBBxNOuDPUgy
         4TyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797194333; x=1797799133;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YhbDHRcbhN7huWM+BdmZCtRNQCxhuQqX9PzmUgaSADI=;
        b=izzKQXXuikJH0nVV5a7ddY3d4d1pZiaE8snnYvx5mSveqPKu3gwIsip4c6NCw5wauX
         5U80nkOXKpUsCruuDKOdgLORFMDT9z7oxVGyFk72yJftrepRFAdDj2H7P+o+YQ9xxdC6
         bhGfoA4HTbHzpViC7GxHbFJDS8rb0XhaS+/0i/MHX2LTp3PgPPyouEM4yx7PhaJhxOds
         h5MnGb7o51IefSy+sumxmw527kwP5Fe1LauR3QOVb7rSHtgfd+nhuUfi+0oe8+1e2FRu
         AOhb2tks6ANh4YCAMNklnZ20kTztGYkQzbg67olDFPCoXJMnzIeG5QfcHPu1Xf4WfoFd
         5AlQ==
X-Forwarded-Encrypted: i=1; AL+hErG3hgAsPrWefJC0IsLOFoEEYGFTtJXvJaYY4Mvj/730ssM3QYt3GjC69e8mvNFpJ19PZuHK14sQTCzp@vger.kernel.org
X-Gm-Message-State: APuU4Z//ZafMQN5Y6jNrLYNcO6Bggsb0ZysNOwKfjsRIHmgwlEw32SOk
	XoId89FYa1FO+DEqdNWUUnjhUym+P/CNWDllUma6bD0sYI/rrdJCesDM/c/e+A+6TU/W07uUQGi
	ZzdFDB7DQNO9tWJb4qi/hK8JhUeYWI1w=
X-Gm-Gg: AZFdTZftBygam0pBlyl0tBtJ4LVi2Wir7FtEihvcpZZU/7GONn6c31z8r6WhjDcuOwb
	0UwOpR5souofad/Arqca6wjNk4effbLD6mHWr1PVlKyG0yy4Zz5gC84vGQjEJtqAMAFnrwrXzO8
	AJMNhPxFfGLZfqJn4Xju+9sy39megBJkxlGgdnBYN/izMM0Vkc8bgRqsEX74QQaSe1miCeENSBn
	6+9Vnct6Yml/7fvcFzbPBOpOdFchQOpqBymMkxvJCkGUQ3Td4OzsCXWlLcXXKbUe5g2PHtmi7Qd
	oMbpQs+OicDqxlBv3rVANGZtC865f4pFPxfq2q21kUFhsNWpR0hXZVgpy94q3E7X5NfYrEC5u2/
	L1KOrlYkApCWRjOeUrg3dEdeWO1s+IZXIOQP4jPt4pgrq9XYhCxsGxJUmFqvrddrke1FjKTD2VY
	EOxsBZg6GTYeZ7SMa4aSZvvBhk4uWWl/7IaciQjoSGY64mv2E=
X-Received: by 2002:a05:6871:331c:b0:4a7:20e8:8d1c with SMTP id
 586e51a60fabf-4fda8dd6b9amr4684744fac.27.1797194333509; Sun, 13 Dec 2026
 12:38:53 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213113411.2139181-1-wafgo01@gmail.com>
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 13 Dec 2026 12:38:17 -0800
X-Gm-Features: Aa3M54pMmz8f2KgOIol09ARlmo0exh1LOuV-NH6vZ_In9QUdDlArCqQCjoT95_I
Message-ID: <CABOQOSW5NmM6i3NanagqRQgHJAoNK7hQjVaU80V4BTT9n8f7yg@mail.gmail.com>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-wireless@vger.kernel.org, 
	Arend van Spriel <arend.vanspriel@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Ulf Hansson <ulfh@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	bcm-kernel-feedback-list@broadcom.com, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On Sun, 13 Dec 2026 at 12:33, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> This RFC adds brcmax, a new SoftMAC driver for the two 802.11ax d11
> cores (rev 130) inside the Broadcom BCM47622 family. I use the BCM6755
> in the ASUS RT-AX56U. Slice 0 is a 2x2 2.4 GHz core, slice 1 a 2x2
> 5 GHz core. Both have an ACPHY rev 51 with a 20704 radio and sit on an
> embedded bcma bus. There is no firmware CPU, the host runs the MAC
> like brcmsmac does. The vendor uses the closed wl.ko.
> I wrote the driver from reverse engineering of the vendor wl.ko
> (disassembly) and from register dumps of the running vendor driver on
I have something similar, but completely clean room, not sure if
disassembly is going to be a problem.
> the same board. No vendor source code was used.
Very big patch, recommend splitting it into:

1. pmb support
2. bcma support
- I have set of patches in
https://github.com/openwrt/openwrt/pull/27323/changes/4d3fd7e6dee27e214276e145f0f855e48d082869
3. small wifi driver.

Naming wise, it doesn't use brcmutil and the structure looks very
b43-like, recommend putting it out of brcm80211, and beside b43, maybe
change the name to b67 like b43?

> What works on both slices:
> - AP mode with hardware beacons and station mode (one interface per
>   slice)
> - HT, VHT and HE-SU (AP only) rates with minstrel_ht, 80 MHz on 5 GHz
> - A-MPDU TX, RX block ack, one TX fifo per access category
> - hardware CCMP keys, multicast after the DTIM beacon
> - channel change inside the band
> - hardware TX power control with the mac80211 power limit
> - monitor mode with the signal per frame
>
> Not done: HE and power save as a station, MU-MIMO, OFDMA,
> beamforming, radar detection, scan of the other band (each slice has
> one fixed band).
>
> I tested it on the RT-AX56U against an OpenWrt station (MT7981) with
> WPA2. TCP through the router: 5 GHz HE80 2x2 about 375 Mbit/s up and
> 275 Mbit/s down, 2.4 GHz HT20 about 98 / 85 Mbit/s. AP up/down,
> rebind and kmemleak loops are clean.
>
> Firmware: the driver needs brcm/bcm47622-d11.bin. It holds the
> microcode and initvals from the vendor wl.ko and the PHY and radio
> init data of the vendor driver (as op lists for a small interpreter,
> not as C tables). The format is described in ucode.c. I build the
> file with my own scripts from the RT-AX56U firmware, but I can not
> share it. Arend, would Broadcom be open to put it into linux-firmware?
>
> Questions for this RFC:
> - Is a new driver below brcm80211/ fine, and the name brcmax?
> - Is it ok to keep the PHY init data in the firmware file?
>
> Structure:
> - 1-3: bcm-pmb power domains for the two WLAN slices
> - 4-5: brcm,bus-axi binding to DT schema, BCM47622 WLAN subsystem
> - 6-13: bcma support for the embedded WLAN bus and d11 rev 130
> - 14-15: DT nodes. They apply on top of my series "ARM: bcmbca: Add
>   BCM47622 and ASUS RT-AX56U" (v4), see the prerequisite IDs below.
>   The other patches also apply to net-next.
> - 16-25: the driver, split by file to make the review easier. It
>   builds with the last patch.
>
> Wadim Mueller (25):
>   pmdomain: bcm: bcm-pmb: Move SoC specific data into a struct
>   dt-bindings: power: brcm,bcm-pmb: Add BCM47622
>   pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains
>   dt-bindings: bus: Convert brcm,bus-axi to DT schema
>   dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
>   bcma: host_soc: Add support for an embedded WLAN bus
>   bcma: Translate core addresses through the bus ranges
>   bcma: scan: Fix core revisions of 128 and above
>   bcma: scan: Skip cores with slave port at address 0
>   bcma: Add BCM63178 chip ID
>   bcma: Reset the second master wrapper
>   bcma: core: Pulse FGC after reset on d11 rev 128 to 132
>   bcma: host_soc: Add BCM47622 WLAN bus
>   ARM: dts: broadcom: bcm47622: Add #address-cells to the GIC
>   ARM: dts: broadcom: bcm47622: Add PMB and WLAN buses
>   wifi: brcmax: add headers for the BCM47622 802.11ax driver
>   wifi: brcmax: add core, firmware and microcode loading
>   wifi: brcmax: add PHY and 20704 radio init
>   wifi: brcmax: add RX calibrations and noise measurement
>   wifi: brcmax: add TX power control
>   wifi: brcmax: add DMA, buffer memory and RX status ring
>   wifi: brcmax: add MAC control, beacons and keys
>   wifi: brcmax: add TX path and rate entries
>   wifi: brcmax: add mac80211 support and debugfs
>   wifi: brcmax: add Kconfig, Makefile and MAINTAINERS entry
>
>  .../devicetree/bindings/bus/brcm,bus-axi.txt  |  53 -
>  .../devicetree/bindings/bus/brcm,bus-axi.yaml | 161 +++
>  .../bindings/power/brcm,bcm-pmb.yaml          |  11 +
>  MAINTAINERS                                   |   7 +
>  arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  38 +
>  .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    |   8 +
>  drivers/bcma/Kconfig                          |   4 +-
>  drivers/bcma/core.c                           |  91 +-
>  drivers/bcma/driver_chipcommon.c              |   7 +-
>  drivers/bcma/driver_chipcommon_pmu.c          |   3 +
>  drivers/bcma/host_soc.c                       |  50 +
>  drivers/bcma/main.c                           |  30 +-
>  drivers/bcma/scan.c                           |  79 +-
>  drivers/net/wireless/broadcom/Makefile        |   1 +
>  .../net/wireless/broadcom/brcm80211/Kconfig   |  14 +
>  .../net/wireless/broadcom/brcm80211/Makefile  |   1 +
>  .../broadcom/brcm80211/brcmax/Makefile        |   6 +
>  .../broadcom/brcm80211/brcmax/beacon.c        | 214 ++++
>  .../wireless/broadcom/brcm80211/brcmax/bmc.c  | 177 ++++
>  .../broadcom/brcm80211/brcmax/brcmax.h        | 441 ++++++++
>  .../wireless/broadcom/brcm80211/brcmax/cal.c  | 705 +++++++++++++
>  .../wireless/broadcom/brcm80211/brcmax/core.c | 233 +++++
>  .../broadcom/brcm80211/brcmax/debugfs.c       | 269 +++++
>  .../wireless/broadcom/brcm80211/brcmax/dma.c  | 219 ++++
>  .../broadcom/brcm80211/brcmax/iqcal.c         | 396 +++++++
>  .../wireless/broadcom/brcm80211/brcmax/key.c  | 122 +++
>  .../wireless/broadcom/brcm80211/brcmax/mac.c  | 390 +++++++
>  .../broadcom/brcm80211/brcmax/mac80211.c      | 737 +++++++++++++
>  .../broadcom/brcm80211/brcmax/noise.c         | 316 ++++++
>  .../wireless/broadcom/brcm80211/brcmax/phy.c  | 176 ++++
>  .../broadcom/brcm80211/brcmax/phy_ac.c        | 321 ++++++
>  .../broadcom/brcm80211/brcmax/radio20704.c    | 636 +++++++++++
>  .../wireless/broadcom/brcm80211/brcmax/rate.c | 552 ++++++++++
>  .../wireless/broadcom/brcm80211/brcmax/regs.h | 222 ++++
>  .../broadcom/brcm80211/brcmax/rxhdr.h         |  54 +
>  .../wireless/broadcom/brcm80211/brcmax/seq.c  | 313 ++++++
>  .../wireless/broadcom/brcm80211/brcmax/shm.c  |  24 +
>  .../wireless/broadcom/brcm80211/brcmax/sts.c  | 199 ++++
>  .../wireless/broadcom/brcm80211/brcmax/tpc.c  | 457 ++++++++
>  .../wireless/broadcom/brcm80211/brcmax/tx.c   | 987 ++++++++++++++++++
>  .../broadcom/brcm80211/brcmax/ucode.c         | 204 ++++
>  drivers/pmdomain/bcm/bcm-pmb.c                | 270 ++++-
>  include/dt-bindings/soc/bcm-pmb.h             |   2 +
>  include/linux/bcma/bcma.h                     |  15 +
>  44 files changed, 9097 insertions(+), 118 deletions(-)
>  delete mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
>  create mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/beacon.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/bmc.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/brcmax.h
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/cal.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/core.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/debugfs.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/dma.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/iqcal.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/key.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/mac.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/mac80211.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/noise.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/phy.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/phy_ac.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/radio20704.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/rate.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/regs.h
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/rxhdr.h
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/seq.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/shm.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/sts.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/tpc.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/tx.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/ucode.c
>
>
> base-commit: 7e987df82b4e02d4c742dfdf4185593cc0536302
> prerequisite-patch-id: fa57f49dce9a06e296351ad8cd6a8276cb335e6f
> prerequisite-patch-id: 778e52b5260b8115cff2ab3ac419b666c9557a61
> prerequisite-patch-id: 8fe12b26c9f4e791154653fe2a8549b65e7944ad
> --
> 2.56.1
>
>
