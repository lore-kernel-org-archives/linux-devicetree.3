Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610629;
	b=33GGNcYaK5jZCNV7ovn7UIKOKaPihd7G/ug8ePRtFWmqaK3S25bvB4Qlnd9VV79OD7Co
	 tLeBCsnHjFqLw5ah7wiX2rI3LkZ8v/SLmQJXiGRrUljnMDf1HU3OUTmQG8CZaD1y1pucX
	 3bUE1vtj2cE30XDNslTZR7FbCI11wJIH41f2kAQbxNIX2gMINAeJ9znCC0wFzprHPeyaJ
	 zxJpZL7wrN8qXMp8bCexTKf0Sv6YX2etabhfGFWx8Ghyo3LvGvpkhQvRMqkx9ia04ChLO
	 dklKUgdAEzW+c42L5y3xlj5Pbt0mXjC0NH+KcjVJ0qC/gWnL2Df/OCwX0WQNGCRvfwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+kDD/eJIBgJNJeZSuuswv98vqISq1XdsvCxiolVexbY=;
	b=flM4owzAyiMcNO4QQLMYzd6mZZ8IUsn5Y9UvhPJguBETVsUITdHYcux7MYQ1TFK2q1bh
	 sUAZlpxCD3IJGK+VpiNTxCCSCT4w5Zg8Q+Wblsee5OL2sZSao/IjcCGoHZqHFIEuUK+pf
	 AoyzHqH3NthhTxVSbXbV4vMuhvZEt9B/MMy2hblpvDknaDEZVd4KPTTJn5KKPohwvSxm3
	 AvC3O3jTccLqNi1WusuCgsV7Mi5qFrzMBV3d3ff3LhUVytHBy+oSJkiHdQBTr8Dw0fiOh
	 PUA1GDXAWRfmSnQSZzL9MCRkieLa6AxKKRnk0jlkpV2BbovcOGBCHgt3+aqD9TJO3LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUJWvqoS;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E51606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 02:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87E51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUJWvqoS
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdab938dc83so1024955a12.3
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 18:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610629; x=1797215429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+kDD/eJIBgJNJeZSuuswv98vqISq1XdsvCxiolVexbY=;
        b=QUJWvqoSZZ/J3/V54qBtZ4BKvwOPEeKRSf/RNYAEbV65t6sA53DAUYEaUMZWcD3B4G
         jn6h4eDTC8IpPA6JpWSYbpnvbRIKoH7rfKBbQcDpNbXPpMtuqZl0FxLjVVOwB8RajfT4
         8wlixryiBEridVCaGNPf5SWP9Sv3jnDgrPbV88BOYZNN3nXH/zClp4NIfKfB/ON8HI6h
         N2jSSPFTzP7uyZEA2QK9xmy4RAXMzSVy5sd/6ku79jiCjHdzT1+Jt0INWbvOvPHOqqWX
         JRwghJ8kXOSaq4wcP2L/pWSbLAEC86SwIW7VszbmqKVVTXCiNpoDTVuOIinEQFA3Arn5
         TlOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610629; x=1797215429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+kDD/eJIBgJNJeZSuuswv98vqISq1XdsvCxiolVexbY=;
        b=1Dx8O+/dPF5Q+XOgTLojDtG1otrQTGOqKiiqReJfk6z9JjpFQYynNY3Q7cS8vDifO9
         ff0D3fUk/+5eNxet8oKYXVtlpbYSxhOSdoSMDG82d/NwHFtp5YJBg2UbJOR9TDv+Ki3k
         Pj1oMEESV7HJW99bgSEdYXZJ2sQF1Cw77z4LTiVIEe0NRbatGqvpqz+RN3jFTWbxQA5K
         10i5bK/LLBpe+QDI1Km6NNsPPtzbTUFt3F3Y7fyntMzi1YsgRNppphFI81FvY1dPwV1J
         T6fS1VGIHSgMOiRxPYA4u2zattf2Ta/miGwOa6efvd+PcjcNSF1sXNzmDQ4NFvy9p2oc
         4x3Q==
X-Forwarded-Encrypted: i=1; AL+hErGIBfSBQZprjyNr3IiFE3Kukk/ThE+fdHqrlYcdOKSxhD6hCsNwG71U6c9Gu992yDuQcHBPUAjfhEuU@vger.kernel.org
X-Gm-Message-State: APuU4Z/vhE92ZCedqTu+1qpy2uzYRKcwIT/eKAUAOSiLUcqxLYV+Eo8M
	b9ybUILwu0mBz/QfrlgASWcTCXwfiBPEzidSUFQC8dOC+bSbU9uyqMtG
X-Gm-Gg: AZFdTZe3qemZNxKEjhBnmbXZD9FdpUoyx+q1zfuMREa9MaZKq4fALgF94j0PgDbUJ6l
	WHvLxJKcljeTbo7B3N2VQniSw45038gr3mQ1qX0n3RmowSSuOxjH95Abq7tYlcxuRVnQrLmr1y5
	cA46ext/Dzrw3qUPWosubJD1xTRU0snwAY9s32Cc/aewD/xqLmKi5pVPQTx3Pg44gveLUZ1dkUm
	U8WaYIZl+k2Tv+ndW7Q79iiNbXqyub5jQwBG2qgpDIxxA8Ia3UDYzcX1LO2afdmZ89/T2960kOA
	VTp+t+Tn/sZQ+ow04GL26PSwFuqXQ4XE3xGVEQO9iDRI8pFQ0WuLkuKkh576ALsGW0xPkawwJ2d
	gNcmfVlo0qh03j1Qlb7nRiHPBdlVDpsfPyu9ZCzm333BSK7EQpfOc5bQLDZAdSQQ3cNn0/43l05
	znfzcdmzqQIvkHYy3Wja7wqDRVhoyebwImegfYLDvpU2t6uejOMPnFZOf3/plfP2Mwf8cLxCkzL
	Wx1FDAWfhrCzEuAO40bfYo40dOiMi4dEEEhiqT/sQYMUyKbX8wZhC8R+GfRhtUvhDB0xsXEDswl
	m1aaWoT2mumASoGSfbNGLx4=
X-Received: by 2002:a05:6a20:e607:b0:3f8:f792:2373 with SMTP id adf61e73a8af0-41561e2efa0mr9195876637.48.1796610628675;
        Sun, 06 Dec 2026 18:30:28 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce156d381basm180279a12.11.2026.12.06.18.30.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:30:28 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: soc@kernel.org,
	Olof Johansson <olof@lixom.net>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V2.1 support
Date: Mon,  7 Dec 2026 10:30:19 +0800
Message-ID: <20261207023019.29732-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <ad074052-c482-4dab-9fa8-fcbec73de1a5@app.fastmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com> <0791f7d3-67d7-4146-8f05-b70a7ece1a7f@app.fastmail.com> <20261204155938.29156-1-idleassetsd@gmail.com> <ad074052-c482-4dab-9fa8-fcbec73de1a5@app.fastmail.com>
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

Hi Arnd,

On Fri, Dec 4, 2026, at 11:46, Arnd Bergmann wrote:
> Yes, that is probably a good idea. I see that they have been contributing
> to the kernel in various places, but those patches seem to be mainly
> for the server chips and I don't know what their plans are for embedded.

Just a quick update on coordinating with Phytium: over the weekend I met
a low-level CPU engineer from Phytium (Ms. Zhang) who came to give a
technical talk at the embedded development competition.

She confirmed that Phytium's embedded kernel tree is currently still on
Linux 6.6, and welcomed the effort to upstream PE2204 support to mainline.
She also mentioned that she plans to speak with her manager on Monday
about coordinating and bringing this work to Phytium's open-source
platform as well.

If I get in touch with the relevant Phytium kernel maintainers, I will CC
them on future series.

Best regards,
Harry Bit
