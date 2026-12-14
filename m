Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276585;
	b=kWYWA69hCVXs67UqUt93nnTwTXIKtUR9sdhXfx3F/Snlidia2b/PLjBB3stgHYlrKYRg
	 9EcP8GJpi/BHoyldKFRYrCjoQi9vKtShKmNi9o9IKCG9ULUugJBLhqJgrW1fZrFJmuUbU
	 hZge1OGCxvo/UJ9LyB3wLD+TgqBDE64z/PQT7BPbCzpwgED3oFfwfr43a3efOf+Z/na95
	 ukWJs2n4Og3LKnHB2/guneRJ9Sle0M4GRoqBiW+YjR8aY2KF21QDGgkgHovK4L5xHhfej
	 ddlCjt9I90deKmQj3D6yyE5LxolMKyhqGgdxECbV57S6jsbIAbb/whwCpZf7m1lYGcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ig4k2EIQQSmj8oav6IgmTr9Rf+z4jSXzZhHjhb5Dhbs=;
	b=wroYOICz5ZpDWwO3ad5crlDb4VNmXz9h8ez8WPBL4EQGqHcHOFf+zyf1N9H/w2XHkeoO
	 emnDtB8cO6+KLBKtGs/6blMj6ICO12vs+k30vgKeMEyHPRRv26UIt5bKS6aWqbumTa/qp
	 wyKjRkGRnPjH8pPQu53Epk6HrHZ4JSjXsYr6h5g058aW2Rmj22HO2sviJdEi+LOmJfF7+
	 KT5DNZ8tB1tNJiyZYLn/yjJJcVHT6+bUlCSdgONvp5YIV3r5HZMPQCo4LsP79kAngKyCU
	 3wSYCaMcraDTf19pI/nXevXwUQCLCATVxgR3HzXqunhv5KE3OYBFHvPe56UDejCP55A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCheyKSA;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33228606A324
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 19:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33228606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCheyKSA
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so720052a12.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276583; x=1797881383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ig4k2EIQQSmj8oav6IgmTr9Rf+z4jSXzZhHjhb5Dhbs=;
        b=FCheyKSAiI1CtJ2kc2QQ9k6jlSJmKll33S21jvS9+LCtZlKvybnlt9tyXUVgSFdyrn
         IujYAffbX+Mj2l3KW2li2ZiVSjnZlLIxDUibT1XCHkeApl4ljFXwO+PsjeEHhJzWy7sq
         uc/c0bqS2zIEfgrfXQXhkPpzkYTrg40581C1ZyqgmLIxD9c70/CR7wXpXHTg/Uefh4Dp
         BXtfNAkup/sUyCC6GA4VncSQ4Eu1EzbbytpCfjbw57y77JnDmWxrCQb6bwQ+3fDBdYbi
         nXSYQ7fSU/4bFrNFgm5P2J/25/y/lCjTFHT7yJlNwk+xI0CwI3mARUJxTs2/718MK5LT
         mVdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276583; x=1797881383;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ig4k2EIQQSmj8oav6IgmTr9Rf+z4jSXzZhHjhb5Dhbs=;
        b=EuLoCFD1+qNN7Op2mQtKCHeMNlJgdHJYsth+DEUewes4JPYpUZ+kA1zFhD/Lb310vs
         pVfGalzZie9fZ2hlPT1oTmzjulHMaaOOqsJF7AMTypSEkWHw+Bq+v+nXeTvJVLzx/DLc
         VD+AxX+irh5LKbeUh/n0ZEaW+IIB4XOuUA8ALhsa+XzcxqzgJTd/0Kfsx2TNMJBivpQO
         lrRWJMyNO6ms69BocOWKmty0AuFJ83fTS41nQZ5wEapOq9ecvkYmLYSdwy8wp3M3g+yl
         nwkl6+MqN1V9KWKh0c7FBBcNzEJmpUYh+sQPZoESd9N4dODjOwf8Hov/cM32JsaK2R4D
         ZHFw==
X-Forwarded-Encrypted: i=1; AL+hErHEstxIatdlsX+4elT4jiphAkrERRVpPqSQ/uKnu2S0ISh3Tb+j3iDeKnfcuVPskZBJuvwVU0MSHvpw@vger.kernel.org
X-Gm-Message-State: AB4q+uF6mHvubocdDqNNRJdvq/8z4PWuvHG4pAku7gYXdXM1sOlV7eWl
	eCfm5DT8t2rhhNxo4WCPLq3D2rl8Hdy7nk1KmCRgeAXDMVpaibK04QFvl9WMMtH/
X-Gm-Gg: AZFdTZfaTZqbmdXUDdxbGbQQclqDAJxXHujAutWSEIxbsUoEM7ixbGlkhFeGybuclpB
	EHuAMBT1WP/6HecHo+fEO+BT2jZVhWqyfea5It/vGsBqMSOF8UXA6EssstxAr8BQQkQMKwEJovR
	6wFR158uhkBSy7qWjNduPI38HBl1c+GwRJq7D5MwhEDuYC0VsEe3oTnGOBWidm4sZArp7ZAhl8v
	In5g4Y4Cw/+08GP42t/Wx/7gjrD0nuF5fP90ZcM3T9pb1mWbqo3AmhxzEYXNPV/O7tI26Vcf/iI
	3wC2OWfVAwyS90W+26z5M0VHQEahjqrrJri6JyssL9dS5UHIctotBoOYlh8PaZsPjsrVpbWMkVu
	13hwTnzDPYA5tRJOT0CahE4jImMqC1rXPYDGAoFQX+/2QFB0Sjn6r1ECQPBOMhSYi9UkOQsa0WE
	z5xYyvHehDGdMCgh2ATF0n41Qf/CJi08uR5ccC+2lN6/pjquNOdTkIHrzjwLFTnnNbtoTBdG22n
	G+pXOlijdEY2EK1DjdDEcl16Fqajvrj/8y/RiKCFPwkxVyaJCmJlspX4h/bBJZ7mhGu1XIQs4Sr
	hDLoFM31YiRH+CCWH0avD2+gOVQ=
X-Received: by 2002:aa7:cf88:0:b0:6bd:2fdd:4d32 with SMTP id 4fb4d7f45d1cf-6c7c5afdbe9mr37530a12.1.1797276583383;
        Mon, 14 Dec 2026 11:29:43 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acb9e0csm2399264a12.5.2026.12.14.11.29.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:29:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Grigory Morozov <negrusti@gmail.com>,
	Jie Feng <hjf3108@gmail.com>,
	Alessio Ferri <alessio.ferri@mythread.it>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Mon, 14 Dec 2026 20:29:35 +0100
Message-ID: <20261214192936.3524787-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <42d2aa00-5e21-4079-891c-0e3b1d863a8e@broadcom.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <42d2aa00-5e21-4079-891c-0e3b1d863a8e@broadcom.com>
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

Hi Florian,

On Mon, 14 Dec 2026 10:23:16 -0800, Florian Fainelli wrote:
> Whether we go with brcmax or another driver is beyond the scope at this
> point, let's focus on getting the bcma patches, pmdomain, dt-bindings,
> DTS patches into their respective trees. Meanwhile let's continue on the
> side with whether a new Wi-Fi driver is required/desired.

Ok, makes sense. Jie asked for the same split. I will send them as
separate series:

- pmdomain: bcm-pmb WLAN domains (3 patches, on pmdomain/next)
- bcma: embedded WLAN bus and d11 rev 130, together with the
  brcm,bus-axi schema (on wireless-next)
- DTS: WLAN nodes, after the BCM47622 / RT-AX56U board series is in

The cover letters will point to this RFC as the user, so it is clear
what the bus support is for.

Thanks,
Wadim
