Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847895;
	b=rfxa/le10Wfd84k7iiyC1dGR6HO1Nqnfmy1iES1ioqlKNXBrhf3XderTO4xv2g9Qnfg2
	 igFOS6gZa+wC8ZvxaCLrFRHEUfgfR/fU/n+Ki/n2ZOHEPsjCyYcltPyGeh+Q4h7gKU36H
	 lU35+eFt1OXnwXIm5vvAGGrLiPE/kByZzVDvbHeeDg43cossrZeFEX+FcOdL5ABJ7oKce
	 9P2lEI+N8DcAcetdwQiVa5ZtqNuQWXwfPA33nLRovvEJNLzBtBExdcP0pmmFE/o4EU3c2
	 ubdaPQu2ZVeVHBs3sqMZVQX8Bo7tr08z46IgGyiFnJQDUuIBcZXZEKjj9MQ4AwjmW3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847895;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Ezz25kgWURJ/2IMVofP+r+Gjr3qyLYvC1eTRuCwXDNM=;
	b=o7ljMndqXvagtv66TXwGGVlGcVhEFxB4x4/6zdOrLOpqXN0DV70q4wp5uAfVysbEPMK4
	 t0mG/LYj7QkNSxHRQ4ZPI+PWZt1gYV3N4oRlAhaVdRCYkDQxPQPjMNgsOZhSXcVWOdf+G
	 1VWPKk7hkXDoLzXmkhdYaMZrxNfvdjhtyih/jXC8qPxJf7CM3Mnp6jkWPNv4JHbvf0QL/
	 r/+sK7RNFWxcogeyVlLM7l9YHkPXVZWJXqkRm3Iz6LeVEWDfyZCT0hEDgW48E5Mg+1BMk
	 VRpmuXEixySoIJ87SW0f+P8PdpQs2NdHUfyMsdoiwMMCaCzWv21ODCgCpK5OM+kaMAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KodBCIlA;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AFC606A31A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 20:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AFC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KodBCIlA
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8b271e573adso644548b3a.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:24:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847894; x=1797452694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ezz25kgWURJ/2IMVofP+r+Gjr3qyLYvC1eTRuCwXDNM=;
        b=iz3mX5aSRq2EKDROvYmhcVH3rfMuRVe/ws7wi+C3CqKL8TY4y0aFCvnYv+JtjWnd0P
         pnSRonds6C2lGAOS1sMRjX1HuMRANqUbGc+5866dgghj1bG6TW96i/R+VjzIz312a0eY
         rFTOL3zNsFCdAYEd/6U1QRtwJVz1iThgIXLCGMh1jelQ5qdNxeIBEqoHF9D6dFuX5juA
         aqznVktABLRZgQMDjCBlbfg0LVher2xyGYwdk+miqZS2q8vTywiBVD1204jahyviYDJs
         3Ts90/1zx6sYFQgecgrRc5eRAtVUoqkP3y9AUuNlYYvmBg3V6DU6p/QhRxaofW2E0NLl
         FUPA==
X-Forwarded-Encrypted: i=1; AL+hErFTWW0Pu0H5YTucx+xBLjEEX19n532O4RHAcbH6VTYFAXn6LUX5rkyjaw3hB9X3SBG2l5hPUyN946Hh@vger.kernel.org
X-Gm-Message-State: AB4q+uEPsUqFY48H95wwoph27zfeLK6ZmE4FyrBAt1vPtqHjCB88py87
	rw8rsjZ8CVJWB4/d8LejMf4iViabYK1/17v043WLG5SCj7pvb89Jhuu0aB6YYCv1ibHjq8fyYT/
	G42W8CC1uyaETUxehuEO+8nOFD85qJdhkcci9vWzz3JiX0pR6q8KIU9U2uQajEL4vt3bcyVTvXe
	wf/beYphVHl3j4zUf36Q83gNWttSzaed9VATZWnUklLC4mXRK/Uf9RFFb+917U0S7Fpz13BORsb
	l6xifkxUHIsKYhGvRwHbA==
X-Gm-Gg: AZFdTZdWwIF7FcjSvqx9RU9rn/g313b60IirVMyOS5MBoQQvDqacL8ujdcuZEfAQLh3
	hbVSZoO4HaY2pEHXSCxrsHTVOBpyLZn0QdWox3xYL0obNZYluXxOwBpdbb25JNBRRiiMByOxQSs
	5QDsnwVXuzk6B8ib88Ne2rxq0OkWd3DuOxi7sODHlGlQY+BszjPrT0F1NFsA7wDiQE/NaxvGNEZ
	EwZncO6ZGHLQLAolpkxAJKA+ahE0POIY+ZUc2domiPc2n2TOaDCK/6+GlMzXOwRx4gOiIIE/3qJ
	JraEXs2AnP5dNbHSNwrCez9veNL3uallgIY08YPpRHsMe7WtPkfvNuLie6r7jjBsjskUJwiI7Gp
	mOCB39nP4nuwTFZNZsniEIapZ1INT8s5RmaPoZUTq+zDZdy0+bAoaKeJN0m8qbukME/5IlHXAbZ
	PTpUiZ5t1kimJxIcaLDNyym2F6AmJlo/FETRGahQA4HrY=
X-Received: by 2002:a17:90b:55c7:b0:3b3:ba43:54bf with SMTP id 98e67ed59e1d1-3b86f6dacf7mr3756346a91.27.1796847893957;
        Wed, 09 Dec 2026 12:24:53 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89f92f3c2sm43547a91.3.2026.12.09.12.24.53
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 09 Dec 2026 12:24:53 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8df6e0c8d9bso840259b3a.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796847892; x=1797452692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ezz25kgWURJ/2IMVofP+r+Gjr3qyLYvC1eTRuCwXDNM=;
        b=KodBCIlAly12Wro5UeS5MdHirdsdDu25nfUHIodkyfv4fS9nhYCVXZRW0wpbVz4NwN
         B1djOlJHEHQzdtHrj6nuhSchoyi8Zh0FTO0P1f6F4efvqlF1+YubQqjMTMf0Z12MPgzm
         TvPrlvANt7J9hjWkhNuoEf49SqfK2UBL280Zc=
X-Forwarded-Encrypted: i=1; AL+hErEXdb3tL3XZKg80WzTI4eV8G0ZNe2fRt2N9L74Oo6R4XB5+Y7eLi3uF82CE3ftQBXnm4Uc5kpfq2Ess@vger.kernel.org
X-Received: by 2002:a05:6a00:440b:b0:8df:9f99:edf2 with SMTP id d2e1a72fcca58-8e4feffc131mr3723295b3a.16.1796847892096;
        Wed, 09 Dec 2026 12:24:52 -0800 (PST)
X-Received: by 2002:a05:6a00:440b:b0:8df:9f99:edf2 with SMTP id d2e1a72fcca58-8e4feffc131mr3723280b3a.16.1796847891597;
        Wed, 09 Dec 2026 12:24:51 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d37dfsm2414686b3a.19.2026.12.09.12.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:24:50 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v1 1/3] ARM: dts: BCM5301X: drop label = "cpu" from CPU ports
Date: Wed,  9 Dec 2026 12:24:49 -0800
Message-ID: <20261209202449.1100727-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207210426.70691-2-rosenp@gmail.com>
References: <20261207210426.70691-1-rosenp@gmail.com> <20261207210426.70691-2-rosenp@gmail.com>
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

On Mon,  7 Dec 2026 13:04:10 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> The "cpu" label on DSA CPU ports has no meaning: the DSA core identifies
> the CPU port by its "ethernet" phandle and ignores the label. Remove it
> from all Northstar boards, along with port nodes that only existed to
> set it.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
