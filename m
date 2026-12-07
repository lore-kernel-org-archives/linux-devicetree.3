Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615251;
	b=CWTQrnOijVr4jOJ4jvIXZ1rCZp+15vDWZUjTuxyk4OtmUsY57Phudt4X1xXPEQfl68yU
	 8RI87JTd6lDs4lGl93sd0HN9Myp3ilYEmJccOnAPXPZ38DwdbVVk8MVmHpx5XJ8e0vnbv
	 DXAZr3+FcQG0OiZjC801fzqmqvP4eAiQ/WOgZW+ZiR1k1ezDxhEP3DTRmjMeedI0nJTzO
	 C6j340jyIu2hHOm21ZZY3tDWJqk9zia6gdIpdLRIB8YFVCvR28EkQaN6RgG+ndp2pxMX8
	 FJM6jRbWm2qOlr1UukiapeEAtbYGhnBDshzBShQfzQuPlXWmuajC9A+LfNrF7Qv6XQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/piGsG4YsjQ5WzEVjO/xNYtKwpXb+ddjDa7vbR6yxsU=;
	b=W0+ysJDo1oOVBadTwH/8E9L6Hi58GWzeECzJD0IzW6K93FjvEYuvLlkqaZP3Ds7Xkq7J
	 HmjxTSFHHSn0BLcMzXzjdgBiCu/6Chp/ZtQC3I3mVr8JHjOp6EMR9tuuaMwIotqXWv36m
	 1QcmEKbkXwGPJM9SkXbhtuhZVuHH3vXTn1A1Ezfe7veSxkCCAsNU+Tkcjbaz7yiuCqYTV
	 hJoOisOZ1K4j46UGKhwkqFvXyIK6xAt3KfooE8upyyfuMfm1TwzH3/A0e3zMOy+dlkwuJ
	 gnPsl/kgds4KpoTWcxNf1cZfnZtTvxr2OE6uUsvvcrHblR37PQ8u7iPUdO8XcdQpB1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNgj8GJy;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63D4606A332
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 03:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E63D4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNgj8GJy
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f07a960666so28428245ad.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 19:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796615250; x=1797220050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/piGsG4YsjQ5WzEVjO/xNYtKwpXb+ddjDa7vbR6yxsU=;
        b=RNgj8GJyajdJG+ZqbxRuALeLXC1MqdCUPRtxBfxYVECmrxeeEGsmk5o2z+/28MMDjS
         XQfgr/bmnLUSJ8Y52Si9OX2VPniGNOqHIUwSlUaD0P1OMUSHWhINUyqFCSCkZisE1UvI
         TwM5Psa1HY8cOCaYCD9xyUs6IVg7uq4BJZbEkIcVKBsM0jJEzrdD02Sdms3h5Ok1y6f7
         yBxgoU49SKEmaAAhAvgcRLSeU361P0o/ET8KuUvcLlYwFt/Lo1u6mHpmt8NGzmwXyQFp
         v+MqNqGgJP76lyTmc0NzVw73md8irWxRTva+CKffuDP6kjPPJhqaCk606TcZ6BUq8VAa
         rSdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615250; x=1797220050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/piGsG4YsjQ5WzEVjO/xNYtKwpXb+ddjDa7vbR6yxsU=;
        b=gVB1irDrKAr2IocCvZgdcrfOG5XGWg9MFB58kU8Ae1X8X5JzFG9TBbZ9GhPEMmV3Fr
         RPR9awM6Dkt6WBXhx4qBete/8ZoVBTN1o0LqQkJClBwPcz2nA21d+pLcEOOMTZbS+DBA
         eT0Uppm4UbRd5S5ObMYMjjc8NS6VO7hqdsr0YTKIfatfms7xHc2JvxQIvSDbnS7IGq5o
         aclOdfCzPtop4ArGaA0UP2K0sf9B87U2pTnFhicC71WD0bIbocXVsO726LmZth81UAx5
         angKOD/3pvgKucK4Aclr/+Z/qMy6XlfgXuwJBMrs3KQCkcykEENoZjgEA+YtgvHcRazS
         gqcg==
X-Forwarded-Encrypted: i=1; AL+hErE7btsoMtZJNpulH1L1RgQYz7KvkOTUKThdeG4QfuO7S1Omu3Zp3tcrDFBnPifqr+sDBrGnlZjcc5K+@vger.kernel.org
X-Gm-Message-State: AB4q+uFkjoXrzfNW2DcehBn9Y6YbbpO135P+9ZrhqMStE1AwpocuUkBe
	A3mUOOB1K1MVobhOoZuO2u/gA4Dfdz68b4zM/MlkcgnZgyHuUfIEQd3E
X-Gm-Gg: AZFdTZd+zsVhhurFVJaTW5nkUp2x+Xkk3GywtM7epo3yLgdedIdf/krEaoeOdLxHDPS
	y5zlsI1sqxyEG/Ui+GKtgYFEQlaZd04OdiOIzHji5JHij7dOI5bSrCpj3ZiQ1ZJRc/NWzd9Xy+K
	mmI1VqO3FOTu2tjqaNjJQUGK0LqnspF3sWx3O0z4ntncekZL12RFRSZVskHA+2vxzpMm8PTyUjY
	I1N2rzeYu6nDqc2+MytXbFyvlvOYbW9RfIgyhHeBN7JLDTb492zHGHXKxnXQVQZFQyGH7oXydoG
	a91FEs3T3BtHwFjofPsuErXkps/f0iqamq82JkDkRXd5TAwklzGxxBa0PhqIYI5KhaKxRXEQcGE
	1SbyMkNhNTgTJJNJ9jhVxYEmIV2KliKsQCjTSy3jCl6zdj617iixLxJgBOKZWIGpNxsXWr/pPwx
	U6ECuYFb5hqL2RybyQgU034jXEIYnfi/gulyjNdNAs4c9ZASCc7NEWhK/j4Sv2NI2JzW4HpS80x
	2oEiSUV3VVvzLtpvt/xFUxOQiqcyYNX+LTyQWl6jJF86hnmDjMEc1yvyttR1e8KgRUtbjCGaTNO
	GOIVbCEm+nDZuQElf9Cqd/4=
X-Received: by 2002:a17:903:2f87:b0:2ef:d82a:e148 with SMTP id d9443c01a7336-2f1ba1aa4e5mr92177865ad.41.1796615250055;
        Sun, 06 Dec 2026 19:47:30 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c0f1sm41950515ad.30.2026.12.06.19.47.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 19:47:29 -0800 (PST)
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
Date: Mon,  7 Dec 2026 11:47:24 +0800
Message-ID: <20261207034724.50646-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207023019.29732-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com> <0791f7d3-67d7-4146-8f05-b70a7ece1a7f@app.fastmail.com> <20261204155938.29156-1-idleassetsd@gmail.com> <ad074052-c482-4dab-9fa8-fcbec73de1a5@app.fastmail.com> <20261207023019.29732-1-idleassetsd@gmail.com>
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

Following up after Ms. Zhang spoke with her management in Phytium's
Embedded Software Department today:

They confirmed that Phytium's embedded team focuses strictly on LTS
kernel releases for industrial stability, and will not be participating
in or officially endorsing mainline upstreaming for PE2204.

To keep expectations clear: this series is an independent community
effort maintained by me personally, based solely on publicly available
information, board testing, and Phytium's publicly released GPLv2
sources (with original copyright notices preserved). I will continue
driving and maintaining mainline PE2204 support independently.

Best regards,
Harry Bit
