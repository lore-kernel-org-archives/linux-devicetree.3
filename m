Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453075;
	b=PzgLFchm6MOEHjdAJd7fNC/mQ9vk+5A9bf1FwGgKVuNQDxEMcpb2dfSp+QipGS8OhmiW
	 rd2lFkIJ4xfR2S5uwKK+oobM2pYEkSe4+K5GjtYeIkDV4eIeloyzeljmdv2GTHLthhxYg
	 /lJjKQtv18orWN6i+OMXiyzt27BDcK+QeoFvPAYTD036jhgS2lQdeOxDdB115kzFmI1FN
	 IYTQMDMxODch9LNqmkoWe2PDR00r1SoKxzEuZPMudRsxFtFA2UrT8vFi566aVv/uTyMLh
	 0ehhn9V5mW30sVKjr4EJJHvmubuT6GGMmQweJgODdaBHgtRoc8pEAuFqhffDc+wL8Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+y+rWj/T1MHwbByYopJLPWN/sYVdML/1Oj6Cgp0xAjY=;
	b=S5U/pGMnwIQ09sBEYHfgNq+pmV3BXg6Mt4Z8U/TlgQnS1uMrtIVniPr7cp9+WTkhQVrr
	 cFdNq3AGCcR8aVK6jIj/tfLPOGcG8BLfmn03yC+puStPEa0n5rhfjveCTU3mShuAjOGDQ
	 PV0yc9uk+746Y1HtE+iBmwtTifHhvZ5L06BEtu6UfCNhyrYTVlWIg1Bs45tWdBKeNyRsP
	 nf28DpscNY4TCU2eRuBk1SFMgSlYuEt2wRMeER2jpHaaohpubhYf0NrygEwi+W1AyXQ44
	 jTh6HVgYxs5apjHWoupRpJzJ52bsVfcNpbZEw75swldZ4zzJYz1QDv/YRJduVNPo1wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ur+UiE+H;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B868606A69A
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 20:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B868606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ur+UiE+H
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5272b99fabso6229366b.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453074; x=1798057874; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+y+rWj/T1MHwbByYopJLPWN/sYVdML/1Oj6Cgp0xAjY=;
        b=Ur+UiE+HfRtxEt9X55GW+Az6aXJUlaKSNmHl/I9RIcGh6c/l1R3y/uo/6twVEzkxeD
         +0Nd3lDdZHmH43YWD65l6wh/J/Hc/vK22Px4z8iG2oiMt6gOBWLHjIRkO7SzCjwN1Cds
         7zeF3fqSixwh/Xm0r3KSNCHJLIKkt/avpmVpvRF8b6Xa1rdA7P69e3L4GQqIVQ0N/Rnh
         wd6U8urhl08BosPZnmP5NR76O4stV9ugxUBOELo6wmEXcPhWdoOjeXh7EQyQ2rhhfqFM
         Q2rrOCOU9waFFjLNp3sT0RLvrINFYNUZQShwVW50pUT+rgD+KbRfXB7mIs0j/u+2djlh
         uZWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453074; x=1798057874;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+y+rWj/T1MHwbByYopJLPWN/sYVdML/1Oj6Cgp0xAjY=;
        b=PWVxUeKcOYWOhldsN3DWuSJyGPIBqSbYBP+HDFcehiIwoW9MiOPRKezxlN7EeMnI5s
         YJYshTI3qRz/YvqskeWI81mjSlTiSx0Rwfb+PNGlc78mWASlgb/OQ119qOoAQofdMflH
         FHkhRdPfPDB4Bjj7LMBunHor/08rkqXAZHrE+2T8NDi/SJTkLp/cHzCU0ZnO8/0+C5We
         pUgTqk6dWKk3U0HbsX4/75VOEElgP3GhOxIsYb8nL4kgxFbi0fFOBMips1HJkRqmftVR
         94bTKDJ2NCVXBnEDtTelRbjS1uvx9HTM6xOInkHUDwhVxB6HpEygcPgM4x3Z7rQb5UPe
         hF8Q==
X-Forwarded-Encrypted: i=1; AL+hErHvvGwp6bGcf5fcPhy5boJnDiLjWwcbxg2c98/E1+eMu4+fGdatCxvrm/T33zNmle1H02cyY1F9nL4Z@vger.kernel.org
X-Gm-Message-State: AB4q+uGqDMqg1IltpgVq8Wg4rekRTcP85TpqavSi3daLx5d4k0jbd10I
	fnAe/yknpgPClpiGyfbyxMAAe3ONr0TvBPcxHEbkupMQSc2rnxlxAqIh
X-Gm-Gg: AZFdTZdiySByAdjgmXFG0N2/XpKHeE0bDf8bPNTQNfTfghIkIXDZkiy45Zcd1//hyDC
	ePjlKGext82AYtg3tTnUt1D7N+U/E/lBDECBl+wVOuKLph0k2XoAFQydkUg4hiwsE/qDORgK4In
	KQrGuhB2ls5UWAnjP3FbIwunlai0pttA6CX7chvPyn3UsKrwN9CdtS63MguWJTviV/LDgE4J+A+
	tNuA8qZ1y8OKuqy0CJlPnWzGEPj7blOz++rF/UYmMQ+1MS4WBcj0O477p5MEg1JbR/+Ghs5yxpe
	IkUQ2h4zr112yT/pNWzfXqaJ6TqfpugHqtoDtWtxvKJVnKgCuDgbKsHilflpZaPAG/A3l0rKN3/
	G62vTBs8qLpkInmnh2hML6kzQvI6rhk3C1QmWVbnsvBVvBJYfPdhY5TDACVi3pyIBmetelHuo5w
	8JvaxdXhtUK4kw3lIhwNIFoiMSUa1wPR7F+YyolreLKD+lHJX8C57KvuS7Hgy0g2SVEkq7mfY1J
	wMN9EXbuJSEYuV5evMqiFqWRCwaFMSQrocAn7P2E61yQCkFkYsLYl98+XIERU/Sp1922K/m0ztj
	xs8caALOSfo0pEPutlCWQF+e/bataJ0sa6fv1jED8ezN0K1J
X-Received: by 2002:a17:907:86a1:b0:c52:bdbc:5860 with SMTP id a640c23a62f3a-c566e3f225amr374913266b.12.1797453073625;
        Wed, 16 Dec 2026 12:31:13 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1201sm107836466b.31.2026.12.16.12.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:31:13 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Wed, 16 Dec 2026 21:31:05 +0100
Message-ID: <20261216203107.123295-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAD++jLnQe=juJ+FBxLTEuPuVuth0wgBqpsqC5tNJ8Vh6Q8Sgkw@mail.gmail.com>
References: <20261215224738.191955-1-wafgo01@gmail.com> <20261215224738.191955-4-wafgo01@gmail.com> <CAD++jLnQe=juJ+FBxLTEuPuVuth0wgBqpsqC5tNJ8Vh6Q8Sgkw@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Linus,

On Wed, Dec 16, 2026 at 10:24:19AM +0100, Linus Walleij wrote:
> Have you looked into extending my patches for the MFD PMC/PMB
> controller to also cover the BCM6755? No hurries but it might be the
> next natural step.

Thanks for the review!

Not yet, and I should have looked earlier. Yesterday I sent a series
that adds the BCM47622 WLAN power domains to the old bcm-pmb driver,
with its own PMC3 keyhole access [1]. Your bcmbca-pmb already does
this, so I withdraw that series and add the BCM47622 to your driver
instead. First the two WLAN domains, the WLAN driver needs them. I
will send it after the merge window, on top of Lee's branch.

[1] https://lore.kernel.org/r/20261215223856.177803-1-wafgo01@gmail.com

Wadim
