Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585514;
	b=EXIguGW/XKm+Y/A+7jDFPVf4PWKeFPL/6CgPQsjmMK2sOrQMBaP1Vz1ebNOGBp4kbsYm
	 06+YWUkUJj+MCPf/g+5IHrw06a2KrXIkihwr/yUK5dgIQtLkbBRVzncv3kOgmqaivExC2
	 EYW0o+4Us0IODg8809WZsiv0EPhv7/thWfwJihNV+wrNWrwY9/f4YGRZVH6uQ36xBTunL
	 P8OyPirq6HoO1V5TDQSyNbWtfLEHlc30M8aHM0Ag9BUyNcmQjfso4ypnShrxWDn3rqqS9
	 v8+vWPRtUvYAEM3NK/cM05amdqGTAex+/SI9bIXLyQxYdb3DhP8+moYQs4Z4W3iGoiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2EeNap0uX6fCRX+ghhTxfGwwKwmS4HDG0DVktplWH0Y=;
	b=ZeimeR6zIEI5AeXAzPSxC7PnS0OIYpMPxtaJT9buxLiSSDHg59drpsMzNUCOqifNpDGm
	 BSj/OnDNtTF9w9sFpt8JEq/w7tmdrM+YI36ZKSxIfSxsQJ1raTiZ3+zNMZScAC1V2xiBs
	 4C4i4+wUvKMwuoRIRcqNpqiP4qiOWeTvXcRCU0uhMSHZJbmxrMl5YRo8Td0z1Ur6+9QhA
	 OaeLb4V8d1n39+58WY98AUGxFttwkdEWXUyObuqtoWK6y7vJV8y+JLWIVdTrLS9tEh8eM
	 74J2IzL+tkUMpmrmjlw22OxyO2nspRNcialyoP/SclX7HNjk89YdtKKpcPMhCkqEqDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R/dGFzaO";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618A3606A321
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 19:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 618A3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R/dGFzaO
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1996344f8f.2
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 11:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585513; x=1797190313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2EeNap0uX6fCRX+ghhTxfGwwKwmS4HDG0DVktplWH0Y=;
        b=R/dGFzaOdwt9cJrkeK4+wljr/36f5YU/7MC3BCvymLR8iT8eZ8g3RInRtE/1fpt56b
         rOhgIcbZ2K23mQ3PZ0S3z+e6lI7oFkO91nZqXwOnh9EWpv+hyFqGnp40KdJ5/OFzwG+6
         iUG5jIXzXmM592GQo0zmJzs/L05MZ/aTmI+VUC4xyrbl+5Bc/NX3BknX1CvZNXHgMoC5
         EG4LT+3i1uDxrqVMwkDyq2d/dd1aEs1io/zIf/rejpTy8mQ8UFuxfvJUKwBcr8fyyLTx
         xVkPSRLNMSx4zTPS6GjPd99CaopAks3rrviJRlK2cb3KfhVygHkTeDCqbpUaX81xFRqE
         HGdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585513; x=1797190313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2EeNap0uX6fCRX+ghhTxfGwwKwmS4HDG0DVktplWH0Y=;
        b=R1AHYhzujF2zhnmmcFzRMaXMeq4gg3Z46Vwj/w7suMGtLgrhXBEWT3OeU5Zwrw59bH
         xXkL2g8fI/TO7zH0VSkUTwnEKTE4OmBLc6tsEn+D3er+GeVJVwp8HFn4HgFL0zgDKqoq
         4xrJLWp5bggchfLsAiMhsy+sISybCOc1I00aciLBlupBX9H8kFtQDDmZCaW6qlvjDfoe
         P5SA3MA9erJ1NNzl5qH2rNebV5OtCA3O/SDwZ5o68U9UthOK8M5sp2NtdYT6N0pdGmSi
         r+WoYcTN063plKp9v8FVSecdRs0i8pI2OLruOkeuqhR+4VPnRrT50QUurx3evCaUOc4S
         yVrQ==
X-Forwarded-Encrypted: i=1; AL+hErGnlgiE7hcLu0+VRsoGm7rEukUfCD4NsIijR0x2kfesPrnPxQg7dUY3Zclcr/Yg1CmKToxTEX57UAkp@vger.kernel.org
X-Gm-Message-State: AB4q+uEz//DQNMg+beaUbo5zcOFZDQ3vMoiWgYr6B8G4XCDJv7waSvUy
	BAzWYY98bNCs/rCLb6yEvP+2PnmevIDXTrghycpHZBcbOb942K9IGAKm
X-Gm-Gg: AZFdTZe6iEjW602YtGEt4c4I+uzTb+ubL8BWLlDzODO/1TUonBB4yBfg85PS/Ki6zRx
	YTD3rIALQ61HzU6U5A+aM7iV+QymYqVHgq29UIaean444EWCOPnwdKwIs0oBasxWty+ZB1QdkkM
	Vu+KPOKrdmddHX3yPom6blx76bRHz9F1dT7BTfF8hrnLwRKshE1q/JLPPTcdcFG4hWw+/ho4YrA
	XhoM/Uxb1fX4eX+KD+O1f4A0D4UTYJ7ZSct4jncF5/xR/ADKxgPDmzap1F5rsNkhnCnMFCosGMr
	ETI6P3zJp7xT3Kaw8OqzUVljuWQQ55wHHiGi5DQvLOvXdYYIYhpcX1Ij25uV9EXVvrnUCuOvAXP
	lqeT1D7Orv4QUyVhQPQx0337X9nGd/Rz3+Pnc0y89A1dlycbrqmtkH1QbTgM/Z5j5LRAr3/PQVa
	TZlyuZ5CDYjImzaghcJo/aU6mtOcrPt853jJglCXqBUuhaq5ts2KJdpPr4IKGe3fG20gCVo4aZV
	5CStdW7JDD3xYGjyoiHiLWC7l8i6Nnv2jZYQnfQCQMGL9Baz7T8geF2hZM/H6qFAQlPOan1N2Gr
	isMRzeESRjvSUlis4TFI72f5DSY=
X-Received: by 2002:a5d:5550:0:b0:4a7:9630:7b57 with SMTP id ffacd0b85a97d-4d1ec16d42cmr12618507f8f.44.1796585512652;
        Sun, 06 Dec 2026 11:31:52 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8aadsm19151230f8f.18.2026.12.06.11.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:31:52 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: William Zhang <william.zhang@broadcom.com>,
	linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Linus Walleij <linusw@kernel.org>
Subject: Re: [RFC PATCH 2/6] ARM: bcm: Add brcm,bca-smp enable-method
Date: Sun,  6 Dec 2026 20:31:44 +0100
Message-ID: <20261206193146.136175-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSWoMPD5YR5pEXTNnjkJg74ZS3W+OHFoq90nKWp+Z-f3Hg@mail.gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-3-wafgo01@gmail.com> <CAHi4H7FF6FNFumAcQYNSC2P9SuexwRp7C_08fEoTbqtZ3gp0ww@mail.gmail.com> <20261206165727.71090-1-wafgo01@gmail.com> <CABOQOSWoMPD5YR5pEXTNnjkJg74ZS3W+OHFoq90nKWp+Z-f3Hg@mail.gmail.com>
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

Hi Jie,

On Mon, 7 Dec 2026 at 01:47, Jie Feng <hjf3108@gmail.com> wrote:
> There is already a patch for additional CPUs, see:
> https://lore.kernel.org/linux-arm-kernel/20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org/
> https://lore.kernel.org/linux-arm-kernel/20261205080738.1477219-1-hjf3108@gmail.com/
>
> This patch can be dropped entirely.

Thanks, you are right. I was wrong about CFE, with the direct SGI from
Linus' patch only the target core wakes up, so no pen is needed.

I tested both patches on RT-AX56U, all 4 CPUs come up (4 boots). I
dropped my SMP patches, v2 is based on soc/next with your and Linus'
patch as prerequisites.

I sent my Tested-by to both patches.

Thanks,
Wadim
