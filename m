Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673251;
	b=SevK22ZbTJRpm6gEzmrvkduMFxt3hA0ukNoBdzQVXCeWA83pE8J1V4fw6KVRsm0tuMaP
	 6vxkLf2r1WZnEzQ5hmmdIMiOwMH2ymISUaEA6nFpsLDPFPVU7wiOsMB9hU8fhr1vbA41I
	 kpxnrBg3HMzpsxnwf3qO1bNnyudtOHpYkMxU09iTvbdNIWLIHEfQRZGKIzjvJNAhgI1Kp
	 vz9Q/Xxb731WwMTsOtHqyptq0xBgDM8xm/Z1PFr6nCifljWaH7qNivchP9S70xaf1at41
	 sPbraqT99GuTzTy2N5xN4W/zdYUXEfXVrbQgxQmcCJZPZVuisQL6aZbyf781aquzo5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zq2Mb0B3i4EvEOVHDZ04xpQWXsSDulRsVlgQdhai878=;
	b=gVG6tkUyyqyJnxHEpcCTGovb1EJS52DmjwEXBjADeuK7pQE8Ql8jFMTncNleSY7EgnHr
	 vi0qNNJc4hMCAAW4opEMPgPCsRqFyD6P0xhI6SiMdK4+cYOydWWw5uMeSbu/HLXMCYV1U
	 YGhJHTZ5dC+OKMW9XB96/xUNFZtci5F9gGnfHYHkeyoKwWstol3Yzz5AlkjYO0jXPesfy
	 qDwA9ebek9hTj5pp0ZA/tuhzUtcDGj4cUB5HE8ib02TH+UTds73qoEP1AEyKGgHWU1uHV
	 SxobcCE4yDmmJuZhcJ21ZXhmVvE/Z0C5fz2HlemXZ5U3vgOOU11ORZqFuaN3/k1PBUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEkhyN+N;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02699606A31C
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 19:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02699606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEkhyN+N
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a9be758734so3059746f8f.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 11:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673249; x=1797278049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zq2Mb0B3i4EvEOVHDZ04xpQWXsSDulRsVlgQdhai878=;
        b=YEkhyN+NOHjEJ6+iXlBmKjXKb3mFyf9KgZBF0HtN4QWLyktDXD7Pp1jp727JjoUdHP
         7S2v417Jq9sxjyiqiEcIK+lJ/z0WYi03/StboM7PxedMtqyb5VCxiFtZde6AkyOTp07v
         PWSBAnaiUo0F1yKzj+GOyWv71blzDy1ev5HpV5vZfSTUbdgPuoXTnmGVyaJfIDG79/T7
         RNMbAZgnh7fV+p7nhEpOOZVIHkc+ZgTv7r7nrFFkjqRiBuaBjLg5uhug8DtF+cJV+K+S
         v2ctwYf0DW0ES2ftUaPZSf5kn/IzwV6INYHixMi4kZFRaGjDH7uLeLiYcmPpLdzWWe2D
         HQuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673249; x=1797278049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zq2Mb0B3i4EvEOVHDZ04xpQWXsSDulRsVlgQdhai878=;
        b=arZmM4LuvlkzLYUmLvQPBbXkJUCIAZgSkyAJj4+4eOrq2uefsn5uw/ccmruXHRghEo
         QypXY0XOCHCC3KerIShrin6pPN1mb3rwpBGu/hL883oSoQAiE3B64PHKUffFWblqdKhs
         av5L/+KDTMGqaNxzMQWHCSJx9pPxlOkm69ag40HxoqilPzaszmk144iHXl/Y+ZM+w2Dt
         Xqgy2amoxBp8RBHJKdUMBtVJJgBvZ+8Tkw/ZA0Ofpkobx5XJDHC//AP4SyTE3qX+qb0x
         4KGGuK2AL1m9I91ZkUj8/85cN4lvhG1i4O/kiEosFL/NFLwUtIsSV6gyoZzfFRiyN6oG
         hvag==
X-Forwarded-Encrypted: i=1; AL+hErFLgy1Byu+Tv4EGfSp+90GWS2aTFQZKuTJ6xbOjUS8mJWFu0Baivi8mm1Z07kxfV0uS3mp0dv/E1rR4@vger.kernel.org
X-Gm-Message-State: AB4q+uGxglW7eceMCYra0NUeS38EqyHieUgbKZXpy9vewckM3JGa5iZ+
	B29P+dfKpl18RcG+0zqjo83rWl1RDXVIXKimnBNBvWLWyZZGcsDMMbsp
X-Gm-Gg: AZFdTZekBLk28S+0lCbKkCp+V58k66Kja9MIbm7Nx0GTKbljKmvd7fBDFADD6bzLnq7
	uTKvokMemOehHMGexuATfuvtpTImQkQyDCKTKLcJqjlrkc20I8m3wFdZIT+Xup/ivcxwoWMPgqq
	48QmULpc+pI6ssus9UyAWXNOxwV+AD70VGDK0VFebVbQJ30DcerQ/+r3boO9QDs3LNOABR55WP4
	0igJPINlQHsbs/by1/MpmkpwDaPxDgZyPn8rKxMdQugdriLRtBoIrnlie49n4FhTNope3YFlADh
	JTSjpy0aV6n79g08nnUWSWwl8kHCt5M4OIUXs2Ce1FSAN+T9tIQYebO+eCOLGiYM0NGn29Yh6Ws
	VgaLXp7/HtEtZgztzCx2zKMG0mP3IwXNoV/DtJUraFWfO8Y8ymNbq20bK/iOtxLeAOJBMLn4MeC
	upp4lcmi1mcCbJeKLcqOO4NJseCxgeeT+lhINmAXRWKaFM0A35udd7eZQCwgC+ZxLSMnjShwjvL
	0wkWD5Z7Ul/MYfKf00rb1NpGFAkLj2CPpqnsBSepZOY4/BvbUjpb4NIQGexFfr4J6vOgghFGKTz
	SuBMU7iCS1MfPy/qRhJKK0jw4uWxrd+IoIGZazRiSpcbVzw=
X-Received: by 2002:a05:6000:2b89:b0:4d1:5412:fc56 with SMTP id ffacd0b85a97d-4d1e8dbcef0mr15163933f8f.12.1796673249122;
        Mon, 07 Dec 2026 11:54:09 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm26861148f8f.35.2026.12.07.11.54.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:54:08 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Mon,  7 Dec 2026 20:53:44 +0100
Message-ID: <20261207195345.14981-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAD++jLnaF7uAppoachDVd4Zzy8xm0Q0bHAz6fDLG7Fn3ADLLLg@mail.gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com> <20261206193528.136838-2-wafgo01@gmail.com> <CAD++jLnaF7uAppoachDVd4Zzy8xm0Q0bHAz6fDLG7Fn3ADLLLg@mail.gmail.com>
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

Hi Linus,

On Sun, Dec 6, 2026 at 10:07 PM Linus Walleij <linusw@kernel.org> wrote:
> Don't do this, let the watchdog handle the reboot.
>
> The following patch is already applied:
> https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-reset-v1-1-9577d65223d5@kernel.org/
>
> I don't think you need any other patch so drop this.

Thanks, I did not know about this patch. I tested it on the RT-AX56U
with the reboot node removed, "reboot -f" works and CFE comes up again.

Will drop the reboot node from the binding and from the dtsi in v3,
and add your Reviewed-by.

Thanks,
Wadim
