Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398735;
	b=oW/Mz8BFU8a0DEOPYLFW0URLJIYx13YaMC39lenFIVZkal+0wuOaEM7NwAGWbmf539uK
	 rL46FLxXaYsWaSl4WdmtJgg+b0zlpPftbUSlzNmMK0tX8orYfrMfuu9p+U3yWAQN+6EhV
	 CJa49MDOIFL4uFjLDIxPAoMpV0zUJsEvT4oss55KLs3/uq94yWKA7Cy3Qmjr65hKQuoYb
	 CaBUL+Ccc7Qs5Grxd9sIZcxYfh0/u561keGEaRntXadj+y5Bv4iSj52YSq3JcVw2nxhVD
	 aURD68afArCNlHXsLTHNsGvSrxbLK1X7EL+dhZc1yqWXB6AJOF0xDzd33+Ns5drufAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NUzdzSRY6vfIZEoRZrDn5OnZEfz4gijA28hRuWqLblU=;
	b=d3ICTEvJ2mxCvAj7sSObNfQmUjWwZDzPA47DKzU9+Suwtc/gDVbwAdl3f8F4sxCCcx2U
	 fihPt+BO2ID4arBmb1YtswudJr3YV6ZMD/dnIAL8p93WoGmWa6Iij9rTgyMNyQXb8SC6c
	 Fq/gTH7Lw1WSRKiwGBFkGDrVWCxBGTpa2xBcIfKB4npHn5e1ZKjHlj7p6R4mO4WTeO2TZ
	 CvqMJnAsCRwlu4sHOPTtCko1f0QrnZgJ7AJ9SR/IdAz2MrllOsYthw22y2sFE8jh5YJpe
	 MHJ1CQOe9LYl62b7/zk7vJL2vIQ+rXix7CCjJ4hVwhzJA//o/YGKOr7Wio15W/f2QAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Di5FDneT;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2206D606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2206D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Di5FDneT
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c08539c827so924696e87.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398733; x=1797003533; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUzdzSRY6vfIZEoRZrDn5OnZEfz4gijA28hRuWqLblU=;
        b=Di5FDneTYEW+TKiMOjgOwzg2uPkjKhR4DD6oHqGQmiHSjfbonH3SwhqubE7FcbQ0e0
         GpK3lRTvf2TOY7qOpIFK+0Hpq92bJpTIEfV3WU1BU4B++G3wDKKINyQL7ti6bkKWUmFB
         4+2CX6VppTZSFltY57EEXD4EgmJr7cKSDDn5CHI8+Z/4PuZ64beatGS0Eb2b5L7SygGx
         OS/RgFJRQ5gxGocltYeUyWd7SXdPr/rlyopMEwesildLzBWxJ0IpVLupGXPsyKrQwrLQ
         m9QeLfO6Y00e/d8dDb5Ky4tdTTXS8HBum73xycfr2gQbAWhE5vEzwX/EKaYmr26QZPi/
         1Dsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398733; x=1797003533;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NUzdzSRY6vfIZEoRZrDn5OnZEfz4gijA28hRuWqLblU=;
        b=lRgioUgODAY7i2GMEISqz006IW77CpHmVfTwgtGWSFsh5+uHMs/wwnoI8zk2dX4ze9
         tSRehsLr0wvrXEoOHSZupk3nYvtWsllOaO200rVgKlgl+L4lDfTIA8/PeW+FgBJhplJw
         shOfMDdl9BAiX247wFmpLyzLmSUp2WOv072+86q4J925E5nOA+V0y/tE8UdWrB80hlAn
         OcYNjWJjcr4SC/ozpvmLsr/xUi9mpruvMm/EwPS67Ci1yUrz4TL7YLKTeILjZYhvvRLe
         aYgFPcnMBJsjvFGkVjzmgX9TOVWuU5J5E7CYhXJYBeKIbxJSsBJt6vgYzfqwJgCr3W49
         F6vQ==
X-Forwarded-Encrypted: i=1; AL+hErFJl2aHYMXqJMW5Xnuvy1tf1qBMkTw9J0rFtfKW823X7H6NUV16Z7mKq1aYjRnUoblI/o+BNsl/8yX4@vger.kernel.org
X-Gm-Message-State: APuU4Z87Epy7CNV1KGOGLKe7Rs5YgPKvPxWXGEOJ3qRPDhltA+xyDEef
	r2+JubaPVkSxFS9h+9BjTOXBjWFOwWrzXO/pEsy4NQWsk1ncR2I1DtXH
X-Gm-Gg: AZFdTZexTNuQxyaAInpf0Z44TwIhpHc53C5XiAORX3P+ng94RbQfenx+NYrZA8Av3U8
	ctqMJglD+hI+qSnO0fY94/2ZIMgfWr1LPwkgo3eXlomhSnepUiq+6xYnEJfIfmetAj8vxtNFXIl
	ereIFpMjxp5G2E4rhlwZ3XEAq9vaqo9K6PqDLuZ414HN/JJXiFF4J91ux6NvrUkLcVE5eDyIcQZ
	XLf6cakVN8gekfxdMqK4VfxCYeSmOWFCHutm7iNY9bfv0MUA/p24PVEXw2UQfOmt8oH1HPcnk0M
	Fo/8HLEv+VTnKLzCcVfxqDoe/plxZjj78KgJxgccdAdYZOB4lEQv92M9H8zGJxzBzqssBsyWCEo
	Ke5iP6aTzxt4UDb+DcCdL9nk5N6P4gLqy/X2JGto/+K2Kv3HiOP0SJStVvJusP1kGJaD1xUbTWR
	suIQxJERAyXdb64T7oRpPSzoTq3Svxlj1nBucs5m/QEzkc06L0u0GcLnQxLPR1UHyFEjygqdfdH
	qcbAB3eDDcA8GnYrPHAsX16B7DleS2+YbsHi0yVyoYlQFGgbx02JjJlBx4gGbdIqMu/6YfbsvTq
	9nKaNmMsd2k31qqB18GetHr90uYWbal+Rbf3wAMs18CGUxe99Qqczmo=
X-Received: by 2002:a05:6512:32d6:b0:5c0:53e:6662 with SMTP id 2adb3069b0e04-5c38615b640mr662971e87.12.1796398733176;
        Fri, 04 Dec 2026 07:38:53 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a71117sm737037e87.33.2026.12.04.07.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:38:52 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-mtd@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v8 3/4] mtd: rawnand: Add Cortina CS7542 controller support
In-Reply-To: <379149174f8118ff0a85960727e26ed627338cc3.camel@pengutronix.de>
References: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
 <20261204-b4-cs7542-nand-v8-3-bb068644f71f@gmail.com>
 <379149174f8118ff0a85960727e26ed627338cc3.camel@pengutronix.de>
Message-ID: <179639866369.3.18003464810162787848@gmail.com>
Date: Fri, 04 Dec 2026 18:37:43 +0300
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
Content-Transfer-Encoding: 7bit

Hi Philipp,

> The dt-binding calls this reset "shared", but here we request exclusive
> access, which is correct?

The binding is right. Global reset bit 14 covers the common flash
interface for NAND, parallel NOR and serial flash. The Almond+ DT only
has a NAND consumer today, but that does not make the reset exclusive.

The next revision takes a shared, deasserted reset reference and keeps it
for the life of the driver. At probe it resets only the local NAND state
machine through the NAND ECC reset register. It validates the NAND child
before obtaining the shared reset and describes the affected interfaces
in the binding.

The candidate booted on Almond+ and read 128 pages across four banks,
including the same raw OOB bytes as the installed driver.

Thanks,
Fil
