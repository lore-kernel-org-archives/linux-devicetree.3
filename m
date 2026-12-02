Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187655;
	b=wGiVmjahS/sNXinTsxtmYOsDjaTwwhx/RVvhQdqYrAr+u4eF9Wfk+3oNEMkf8voxH11Y
	 LGx/6ixmmpNKWCQI+1U1MvoVIe86Jw66K/gyqlGvHCKw+07hJmSQsVVTX8vAqQwgb8b0R
	 v68DA6L9tJeFfnGfyEik60YCINWmI3C3MU8f8O7jUcJsNouYoSO8eVujEX4+rLOVYCwEc
	 v4uAigqz1oHbbpAF+BKKYU5pAupB9wErXOGWUJ8GhnkYL+QLpnL/LkgNWH4UXp+f5n7rB
	 es2uAD4Foi/heuLwEhOCd6A6h8x3Spor3wtG0qeIdFr0zYysWjq1JQCWhle69QEVe8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187655;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=jZct+lvc/DVkwoUL1dqp+8rq5tWbkLgf4X5Eif+nJOA=;
	b=kcZQBsqCS/nK+wZscCgYGoMD9j/5pZcHNt3vZ9p+acjrAn8UzhdGqm0qq6/DuHjO2r28
	 EIlyb3T1YkC7R0iChSfprofinytVdJaYfJuTOdvANi1J+ov+m3ldzGzbv25d/qYc7788X
	 2Iw2iazqbPDf2hVyzh7YzksvEgTywPzD/wBhdAYkpzcEVJhqGdgMXx8A2lpFJlDsch346
	 8rim5joUAegRvUHBRKWxx2I2txYX6r0sF+PplGjUeTy1Fb92mgrDlydVTNoppKPG8sXm0
	 TYc5t7RxsIs8j/ObB86D8v6+5o8IChO0tdqdRmZhMNEYJqPIbdj5+TWJdy+SSohP/5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="Hz6/KELt";
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B00606A32C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77B00606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Hz6/KELt
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso85048585ad.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187655; x=1796792455;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jZct+lvc/DVkwoUL1dqp+8rq5tWbkLgf4X5Eif+nJOA=;
        b=rLPrxazgUoEP40BPZBH+F9GdOngr+OrB78zn4Mx46ujlqkBUY6cAosWtl3MA5Ni8qW
         cucz0qABmrXmxvJTP2xwktZnXkjxwJjpLun7bdCEJNRNf0fqB32FniJbGJNhC6gfGl0k
         IpaV14TV9YPSOrQp2Ya5ufzuRL9GgssFsWgmuziiQUZ/abX95mkeUfyO24jaVwCLKKuG
         zsDQ7zVTBD96Jrgiyw935DwyceNoeZhWkeTyXSPECuhGWnC/pK0nTdaPo/4WQb4idZGW
         ipA5oJeMMehBp+gt6a7G8IuQoK9jk+i9EiUrKVJbAcwQS0HbCU0ivDVV5iidQWkQo+1+
         IZOw==
X-Forwarded-Encrypted: i=1; AL+hErET+EBdrj1n2h+XJIxsWDeoJUNMXH5YmSbSja9ompWWFcyHLiwTKJ6jEeTzz0+FRi+oWIXSCDng+lse@vger.kernel.org
X-Gm-Message-State: APuU4Z/EI+q5X1dInB57ssUEO1FtY1LP4BFpvNRidJeVEoNU/8X4zftW
	iRFbDEJ8vyc9fQ+f/LJGAFJN3ZR3jB8fUBbxmkZ9LMKzlN2Y3E0bTXi6bgrBNpMRSb/hEQB51y8
	wNFoFZiqBjRtTckeQgLJZETLygVgus2ES2I0tX+DLUbPSa4tS282Jq8EIOkdulEROlrfEQL87NE
	ajn/MO3kqwSRtkGkttPzwRK7s7cROqH6AvUpbW8Ph7wUfsTOMc0kU9cjQZzD/X26VUqiYf8Rm4g
	d1cOYBunvehBsuvqVEhxA==
X-Gm-Gg: AZFdTZc1nvW/klty/lW7UEcY3nn582YEHfNjRrrVdEwwOQZPfNGAq5KDXtNAmYwUNhl
	Ase3v3RvYnLTk2Pv0MJ0h8a2qDl0Uiv+hnQ6jPCszIGhJohJBMOKqzdTPQwfAZiovqt3YVDYjjn
	2pzWK/KigaQXFEP43VqWfWmQ2gLe5VOdZ7XJMHtnv+ILBsMYeB5X2/Zk0FSUumJRDfGTY2DpmWK
	liN/Ckmlrt33h1jD+SdD2VRazxFbCUMlZJd7XC3ejHAPPccSwhRSOgijXHalOLUZi7K1DvjqjXA
	/BY1H88NApqcydE1VBYCTEEr8HvdxEa8Tab4KrxkOqf9cXpL1U0Ub4lVS7YKAVCvrXhC9kiEeXE
	jDPcgy1foJyEhF6h8l09G6utON1mhrrInq92DiUfoI7Dd3yfKaXnH7Nddf49zJh+GN2gfIyVDwW
	AFgJFqQfx0ZMez51lDkgsmXHEQb/rMJ59FLSNu+/wWH4Q=
X-Received: by 2002:a17:903:2349:b0:2f0:94be:2224 with SMTP id d9443c01a7336-2f094be226dmr234354375ad.26.1796187654612;
        Tue, 01 Dec 2026 21:00:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f03f10d2afsm4009515ad.40.2026.12.01.21.00.54
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94961ed97d6so2091234785a.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187653; x=1796792453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jZct+lvc/DVkwoUL1dqp+8rq5tWbkLgf4X5Eif+nJOA=;
        b=Hz6/KELtJxcwJ7ENpG4JKFObi+HrsjVZ79Juf9jLE21yOJscldzO1gbNBGl2X3Y4pC
         KAn7vTGK+WLReGWilQ1G4Wdgnu9Us6bi3ug0Q3O9Tfuw2qCFLZis3LVsexIOsyddlw++
         Bp8rfBlzQ9k9BTIg8VfH+97hGMzB4KkXJVWSE=
X-Forwarded-Encrypted: i=1; AL+hErEwyN3DZ8n9uiKFGHkq+T//J2+iY8s+cffaQtADkKau3T2N4VWe24sBFU3i+pyqwgGQhXkLUALP7nOI@vger.kernel.org
X-Received: by 2002:a05:620a:84c8:b0:949:6c43:5381 with SMTP id af79cd13be357-949ba8193cemr6381181385a.1.1796187653309;
        Tue, 01 Dec 2026 21:00:53 -0800 (PST)
X-Received: by 2002:a05:620a:84c8:b0:949:6c43:5381 with SMTP id af79cd13be357-949ba8193cemr6381175485a.1.1796187652711;
        Tue, 01 Dec 2026 21:00:52 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a09477acfsm1760522785a.32.2026.12.01.21.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:52 -0800 (PST)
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
Subject: Re: [PATCH v3 09/22] ARM: dts: BCM5301X: R6300 v2: add nvram node
Date: Tue,  1 Dec 2026 21:00:50 -0800
Message-ID: <20261202050050.4063067-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-10-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-10-rosenp@gmail.com>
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

On Fri, 20 Nov 2026 16:25:49 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add it and assign its et0macaddr cell to gmac2, so the MAC address
> doesn't have to be set from userspace.
> 
> The nvram partition follows the 512 KiB boot partition and is 1.5 MiB,
> as on the R6250.
> 
> gmac2 connects to switch port 8, the switch's IMP port, which the next
> patch makes the only CPU port.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
