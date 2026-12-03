Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268043;
	b=Jdg1/1Vi3i5yDuJlvtbPVEipR/wptQiAo8zfR+GGoL4nSgPmxKY67FJGoy0CSvBlO3JX
	 rEVjUkuioE9ANTZ1dw/jsC7ArWJ/5e7RCOayF0BZMTi8NKKeeq+gcKrYWPfqZkgQQrxDw
	 TPZI+U+OpBmy6DT6+Z8fSD9LXQRCMXj7oI4DZq+8WjLeVc0f9c8YJAG8oSVH0OjBW50ud
	 MIdjDG/IIfiOwg7BNPT3kzjebqPnqiCRBrGDhgCQB13ypZ6FoeRZUjX8i7ilOmPyLHp6n
	 1HwCm3n/m1okMgTbsdEyX9OJJHu2WECOq+pJGPtrDZzIBR4c1IDwCms3V/Xn6Z7uPPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SRysOtQ1GcCxSIip6OSH5OwlcazymNbAVcMBxFSUqS0=;
	b=JzQYjG9SJPqDThh4H+6vZ0HDx8yhYDBrhM+muZn3fmMZLuMl0Qx5kyeuLE6rUVbTZnYN
	 gndgtM4o4mt/MBU6skPO0vl0vbqxR3KiyoKV2NhxFbn5qS0wz14XAYC/3TNslzcPvT4RH
	 u4tnxMvGiP4MIQiYRVaiQKfwDRdNlhGZNR41DHzeNXyPlYssvhkAcCSyWSKr93328uHRa
	 vRHU76Ua/Kcu1NDAdCHU2zOo1yrj5UOWW/R5BlXIxjuvqeGsmbBerwVQi3upO79drvojs
	 sHAIdoHMgyhwAwe9bEXmzUiCDJgf/9JN2ary//yA6lPxWRBLLv71o8lRGVONQ+dSO4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QGNK+C6X;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D98606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 03:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D98606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QGNK+C6X
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so327782b3a.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 19:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796268042; x=1796872842; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SRysOtQ1GcCxSIip6OSH5OwlcazymNbAVcMBxFSUqS0=;
        b=QGNK+C6XeakGJSM2IRCrb9DoJ3+WQ+BD/78OL50wBx++cde+Pog4ETuzMrzN8ti0y+
         xD1GN+aXK1ppQ5sC0hRJ33rDZ3g7iofPU8eKjlTKFpNWEhu7S5lZ1mdhYo9MDLzIlOit
         4wAK61PvgfLGM8f8zYq6psp2IKUnvzSyEeXE+xhnZqDUbxoVe7uA/4Cu74T0pXv5DbSs
         3cLX/nHIBsQm4BrES6I1CrmANMAylh547ULlUqxqB/jqoDeRLh1z7p/tnoV17hlgxaqv
         fG6cXDSyVeEqrYeo2QdUybwJyMTIVBnnmd7KgEvfXJ6+c4m+XYMU1SuoDiKy+v2EqcUU
         Zf+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796268042; x=1796872842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SRysOtQ1GcCxSIip6OSH5OwlcazymNbAVcMBxFSUqS0=;
        b=AQsIGiUa5M96MfzGUU3FJ0HssRW3ioS/i/IF4hEDVvKHQsQaO5Mf6ujWcj0zIXd47L
         /SKMAI+rkifEUTCpgaEp8RpUOK5uot3BjTvogPQswiWJwt6BDZv32xZHa8om9hhqMaUC
         J3C/TzucG4Q0gliFL9dJu62yPxzuP5zKvZogJBtWp4ounDCYydJfqNaZvuNaXp0N9IXF
         H8qhTF3CFQLbhbcIbMEXuBvRl9TYE2FzaC2RDnTiB7DbxcDLyapvr6mrpKAQS+Jh0DWF
         3ZSZFcnc+/7LMGh1frSt9mL+RVW1vZlE7LbR8aWTrUgm4RacbslsC32KDZIrtwqXiVON
         qk6A==
X-Forwarded-Encrypted: i=1; AL+hErHyyDEnDMGtFvPAuJ5SNE6nP1ZJJ1Gt5WBCziY3WxSpUHGiKaMY9NDxBaC4l22OEbMJPafEv4hlHXZZ@vger.kernel.org
X-Gm-Message-State: APuU4Z+yuoTsFLOSFjmmHkz264x1Z3j++mSHa+NjbXxHZ47weIUAnJcd
	X9F4/QXVLnMg8rC07xKFLiHobU+1jJzaTVuNcAGSXIVNjZ5MFER7uxh62lsgxBa2hQ==
X-Gm-Gg: AZFdTZeDDyDPfnAkKo+4ujTKElvltCIPEjJ29hEVcablOqKKovRSwWYopDvjfs1tF9C
	eD9oh2N5WImk1MFxgSg17fScuxrh7n598KYnCs530uqe6n0FyN46VyFyIwaIzkJopSraapo1aGv
	8VbDiRLt09u0buzFU5e6wW2CLtgOPyyQFk541nTIStxRy6YomD+bkLQAZuFchLZbPrCGhIL6JAl
	9g6eXL/tLD9rQSoheE5maqCfZf7+DRUwjRGn+FjOgBEo3LVhpy29AecYWSDaJmmJESp0GAHZs9a
	RVuV2obcWUKvY0iDOgEyx3ZGlGUNw7Ht1CW+vlEN95SaKPKasXLRl7I0WSObFEdDbtiCJBlL1uC
	DNY+/eJOtzVI9oneFh+fto84cV5ez3c7VlA8QqgqSEIAONMGtwi/aEzJxHoFPzt2885RpB/IWl3
	TqXsH495lFAI9lRKi0NQzonG0QiK+ZWCiLaO8yidhI4vGWIxtfrOR3a7115DqhjQ3QSB0JoxmdW
	DF6Ev21JRJlraIzElSjgNdyNJyqgvC3ZMyiq0Nlj78jFWdtZpXnD6Vou5NGZPtchhvbdK/cPRpp
	W3zh2DwbD0SGZQ9O/Be4nCBsx2WAaQbk+enPxWovGomq200O3GSCe8sbd1rJCZfV2SskBtwlOtu
	8eM22EuXbWo1x/BujVqIOu8y2wqu0ufTzM6zZ6kBH
X-Received: by 2002:a05:6a00:a209:b0:88b:8701:b869 with SMTP id d2e1a72fcca58-8dccbc1dc9emr507987b3a.24.1796268042158;
        Wed, 02 Dec 2026 19:20:42 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873b278f0sm22915229b3a.51.2026.12.02.19.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:20:41 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	s-vadapalli@ti.com,
	rogerq@kernel.org,
	bigeasy@linutronix.de,
	martin.kaistra@linutronix.de,
	vadim.fedorenko@linux.dev,
	r-sharma3@ti.com,
	robertcnelson@gmail.com,
	horms@kernel.org,
	nm@ti.com,
	vigneshr@ti.com,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v3 3/3] net: ethernet: ti: am65-cpts: implement PTP_SYS_OFFSET_PRECISE
Date: Thu,  3 Dec 2026 10:20:34 +0700
Message-ID: <20261203032034.3938726-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179626594629.3146.11520970966751095781@kernel.org>
References: <023fbf9c6866eb976bb77673aca2704b5c6121e7.1796179313.git.jjc@jclark.com> <179626594629.3146.11520970966751095781@kernel.org>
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

> [Severity: Medium]
> What happens here when the arch timer clocksource is reading the virtual
> counter with a non-zero CNTVOFF?
[ ... ]
> The commit message states the assumption:
>
>   The driver reads the GTC through the clocksource, which assumes that
>   the clocksource counter value equals the GTC count, that is a CNTVOFF
>   of 0.
>
> The code does not enforce it, though. Could getcrosststamp be withheld
> when !is_hyp_mode_available(), or the setup otherwise detected, so that
> an unsupported configuration gets -EOPNOTSUPP instead of wrong values?

is_hyp_mode_available() can't be used from a module. The other drivers
that cross-timestamp a hardware capture of the Arm counter
(dwmac-socfpga, and mlx5 and idpf on arm64) make the same assumption
without checking it. A check would belong in common code rather than in
each driver, so I would rather leave the assumption stated in the commit
message.

James
