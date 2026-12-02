Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187697;
	b=g95uHd5xNQ+lVSa56Cte9inOZ3+QxdzH0285XWVDnEcnDstgo0TLj6mchI6vCX/9oxd+
	 buup50bs+uLfKPMPnmwf/AZGBzI097gytd8Pzd50WAndyeUKI0YwkY6/hDuTRu90Somw6
	 c6OdQc44gtc3dX9/H/vRLLLoNrZVpsOCCQou8LL7BIPUJexj/ueZF1xvw2UGjHvA8NTbi
	 jp9lDVewleh9VQNTHN7DoUxnlqbwlf0svnXGQrGRHXKNQtSLcUVrsU+PoEyiUdev2Ste3
	 NrwSYn9WRBZTMqug8uWn4UbxaOG2Kbw+Qc8wyXXXIEKDvDhK8b0Mr7UCZNoqSplpGEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187697;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=4kBGwKHhdAjKIRWOhqneqRyPm0kARfC4QvnNyIyi5wU=;
	b=qnoBImOx19y9FYpx1XnuTJE/ssWzAWSanzDKUVQBzpMCQaxyY9g7xZiIehTY75Z2HvAs
	 A8FKbabSbWbEElm9iNGTUdfHd2s3M6oppHW4M2m19TFfqAJFx9Gf5a0j3k4WUh+m/st1F
	 Y5xC/ukJeyd5ps3v1TFEYCGBRU8lOH/sFaZJM9RcmHkDGgZIZu8KVOmCI76/ivv3+7In9
	 tSTSfn70nZuINrd7dUI9haZcQHa5R5Qsxs6nlPeOnKTDv2QJDdHi4O4MEtbsscQuULW8I
	 pS0OIxiqRmXsXCQq1MnKy6GxmnpQ361R91aEPX5qxy11nZgd/6BFARWgGWacap36QVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="NY2aP/E+";
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DFA1606A323
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DFA1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NY2aP/E+
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so5475012a12.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187696; x=1796792496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4kBGwKHhdAjKIRWOhqneqRyPm0kARfC4QvnNyIyi5wU=;
        b=HeCmSKBurJ8x9BEW4WCKd39/KTQjVH1Mz3yetqsIiNU6dThiW0BPxy+bbSTV/e/iYy
         EpVGlfA/fv3o/cegM1/jFZrsVE3yZsQI6DR06skL+6rpBVLY9Zjp/zM8an9PPQctQdfs
         Fmg1QSe+SCa0d72vXivmooGmihh8oJuUeqRgmyUunACz/VAHXTRy1kmY/S4rT5x34ehi
         yGZP6HBABIqolisCk/xxRqdfvAG922wOPeDnTP4/GTaRFdTh1e9Tl4eDbX4RZKFREjGZ
         dBqsPng0iXnRn0/D1LxZoicFbDy6GGUigsW2i+mQ8rzefx7o6Wo4NNvTeRFMCRiOjMa0
         sZBQ==
X-Forwarded-Encrypted: i=1; AL+hErHGaFKTwLjhbICN86ppCbYeuet0QWzIPSZJLPHNZ/NNhYD189La+WgF7JaWXh8Qex3dxnvtSgupDezN@vger.kernel.org
X-Gm-Message-State: APuU4Z+RI3B34fL/gdUj5Zur7VssmXENgJ5U6asN20soljaed/5rhFyk
	hLcDITk749zZ/hwOQIHhbVTimN4QtXLwlEepPuOOwcRRr/K1phjzG+3RW59/UE72Ib01y1ar21N
	gdLmMuDyockUgQxapoQ/eh0SAX/WjcpsmwxRufhOfUOw6sgoMegOCBo+BH3d1hiBkd2HHFZR5Qb
	HxO/JaKSiQgxWrPkEST13r6YYTInd1wdK7hDg/EVrOzXVcmhNoYO3g1nurWj+VbG1cwKhh1Mxub
	QiwQUqdUFXyM+G8xX/kqA==
X-Gm-Gg: AZFdTZeGPRJ1xx50V5q36TGxNYzEE9qtLl0WgRViT3z506TdDptRm+cTkBekBpaimUR
	tn1Zcafhl/PGoc9PNV5pFQroRYalHoKr9BxPE2yAMpjOCyWllW5eZMZTZDtjps2lm6sIH+6tzY6
	9D4um3gSam4pUmGibXgdCg2A5/8Wau2iOz5VIsLtsc8fu3BMlOqOPhZtxpuev16we8fGcg69ZQS
	oP99Z9j40GQv9WZZKyVOW0Z8FRhf5avGjqjNaiXbru7S6baOsEQHbhcJkTsUGLe5EGBMQmwyVLd
	EMRMB3ei5RGjvblWpo6Iqmc93TiDQWAxI6sgu9g8XFL21c8OjxQj//ykf1CTUUYnFhbmE0HYXbp
	mofZizpxwIUlgFhLuWd5jbEXMxN2mLAt4S937zktTgNVOxJrfVooDiqh+bbWp2UyWRNkDdpObZp
	XeLK3pJlE/SD/oiQGg1Z50tn6nnb2S0dy+8iCFcLFLvY4=
X-Received: by 2002:a17:90a:e7d0:b0:3b0:aaa3:ce8c with SMTP id 98e67ed59e1d1-3b41c8debe8mr37875726a91.14.1796187696183;
        Tue, 01 Dec 2026 21:01:36 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ac86baasm24369386a91.1.2026.12.01.21.01.35
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:36 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495c71055bso1383369385a.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187695; x=1796792495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4kBGwKHhdAjKIRWOhqneqRyPm0kARfC4QvnNyIyi5wU=;
        b=NY2aP/E+k79X09IXDAils8EkBvdR4Huv0o1MICq+IH5x84TOBZPxcqmGqKuO4oa7Hm
         y6+NAnuTGf/xdNg0JlpNAKrQRPp0scu6TSeFZU++LINLbOy0b4FEGpIpGQ2YexqJ94rX
         6p3pc4kqIQMY+5rRYxa4MrMBFXAVgnfKUoJV4=
X-Forwarded-Encrypted: i=1; AL+hErEQfIKVNnsxTORM2rXjfWw2IeztAfeg6WSb0DIXjXQtlzjGNnEANKXN9YYL6fQj4ib/c1CFmAAgw3ZW@vger.kernel.org
X-Received: by 2002:a05:620a:6f0a:b0:93e:c12c:f147 with SMTP id af79cd13be357-949bac9c171mr6556893785a.81.1796187694986;
        Tue, 01 Dec 2026 21:01:34 -0800 (PST)
X-Received: by 2002:a05:620a:6f0a:b0:93e:c12c:f147 with SMTP id af79cd13be357-949bac9c171mr6556890585a.81.1796187694537;
        Tue, 01 Dec 2026 21:01:34 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3f2de5sm2976996485a.29.2026.12.01.21.01.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:34 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 20/22] ARM: dts: BCM5301X: DIR-885L: use gmac2
Date: Tue,  1 Dec 2026 21:01:31 -0800
Message-ID: <20261202050131.4064087-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-21-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-21-rosenp@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 20 Nov 2026 16:26:00 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Commit 473baeab9294 ("ARM: dts: BCM5301X: Explicitly disable unused
> switch CPU ports") left port 8 as the only CPU port, and port 8 connects
> to gmac2. The MAC address from nvram is still assigned to gmac0, which no
> enabled CPU port uses. It is also the et2macaddr cell, which belongs to
> gmac2 by name.
> 
> Assign it to gmac2 instead.
> 
> Fixes: 473baeab9294 ("ARM: dts: BCM5301X: Explicitly disable unused switch CPU ports")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
