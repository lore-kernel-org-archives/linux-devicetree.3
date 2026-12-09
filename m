Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829013;
	b=q6Faomz47WVM9Oi9o2Shg/pfzZdhysXln6QRxrob5AmT8yuL4VtSoUD1JAuEe0aG1GI9
	 pXRngDLQjIkmgfH8WXZg/ZYPIgECeOi8ihjOOTYUJoMFT3rFvg8g2ff/zjoPXWNvRe4WA
	 DSuzxYXn4ToLR6GUmSpAbOBXAfpMi9ttq3LMdtP4oDzlT5UTNaF8QAljmgnSdF6VowAcT
	 8Wc+hu8Ff1AkodgJ5RnCTS2H4yUjWTc9dE95BtZYbB/uJd9j5dDWwLaIAP6bk+FSxKN3S
	 VwDGGVVXVn8v0JGl1vzQCaHF57quANYxbvleCV1ASS/RbiAnIzTjLIQyi56a6g9iV1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HmtuPQ0Pb+dcmA4AJBdwFkIZ0Xp1NzvxMK98GQyzecg=;
	b=KsnqaE0nf0Ib23ZaWIsn9EPskqjHq7SH51sLKzxzm3v3LeSm8Ke5dB6yEdCxnvMRXma8
	 cLaNraY53hlqv7cJniNXKNOKTwprp6yk6C5EizcPXqWpqOqFZIpaIxj8y+sl28wczZ0to
	 Q28aoKuRT6f4e24qyW4zR7/8hTN+tsV0Ss37Sr6elLxpHE5GgXMpsbcCB2g7oC8trCFxs
	 fsC5Q/7cCk2RRVU39KbCWHgV2srqPTVqgn07FG2Ljn27skYWgrAjS7Z2HJgjVuD5QwEcR
	 TMluopL++yCNEkMJxChkbqGuG1E3AL80QU/9eSZj+SKIHEkEMUnfFECnh7T2OT0+S1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yo+Zl1vD;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F613606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F613606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yo+Zl1vD
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf36e63so1562659eec.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796829012; x=1797433812; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HmtuPQ0Pb+dcmA4AJBdwFkIZ0Xp1NzvxMK98GQyzecg=;
        b=yo+Zl1vDaTk/JEEYwBzXCvrC9DZ8+2LQgMjGT+dhD72w3Apt3DiTSgRF02K2MPTbRn
         9zNQ2+wwkUO61jrMM6KssIsyCOSl9DCosFkZjtnAMqGcyLCJE4YtJ8EyMnJH/Gi9gyTq
         FwMbEQA7Pco/XZjnGFFRFRTtG8fERvi/C2hHddQ6vODvBmSZYuTNQDw1QCAhqsCWiCWT
         tR00V/ygyFwZIedz2+Bl0A7Cf6jDz4meeh8XGBaDaspGjMuj5I1Igbu8KXr0zUYIFzUk
         j8f3GGcFBjVwY4FeQyJzPs720cxQGg0UAI8zo3QrmD7SF2BE6J4V4LXcn170PF/kXcU0
         p2SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829012; x=1797433812;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HmtuPQ0Pb+dcmA4AJBdwFkIZ0Xp1NzvxMK98GQyzecg=;
        b=ZkG5Wphc7YWRcK0GQlPxGg1t5NyAgCbLDHkOlTZKX1oIKHKtNd9g5yMszsUxw3n7uv
         x60oSFEqrqfoFuxYXdhcRWc0YKV2t0Zynp4ouKfH29OXjyjtU2iwsEVMsoZwJDwCgzxa
         Il0b7OjeWJi9+8pfbSOSO78KNcYDyNDrj4YbwwxdOjHZY0Rh60oqlrp2CPKXsOVBPNDY
         MpITippUbV5dw8F7ZSLpH78k7uRmMl5knattAZJhRF2svUhwFZFz10zsKBOTK8nr5L8X
         IE5BGyfZUqwRq3PAQlXHWbDmYVSnreJzTssqWcb8AJk7OVI5Mu+oZ4x4ej8RxWt+bTXP
         fBuA==
X-Forwarded-Encrypted: i=1; AL+hErHjGJfSmN4fg0Kj30dwwRVI/tPkfGGIamvL4OJ71Y9DnWKZmjSy+0b+1kKzGwyEVZwy70cEzKcHcy9R@vger.kernel.org
X-Gm-Message-State: AB4q+uHH2Ah9zZ1aX3xVLV+tUoTw5/cltoS/ISr0dr4z/7nB5S/t91DW
	6YzTVkvPie58HnFsJsbKi7WpdMcuwLS+QfvU38i5hoZ3BfJkDbx3H+TW
X-Gm-Gg: AZFdTZdDxO9wfbZrGTGcCvmab1dw4HU85UCzVYTQOaSTxFgn7QvBTcd5JupPSuWhWzp
	kb0BOKvgn8212Ndg9Hw5eaEG99FXkn/O/At75dLejwwxadQ76FsYuMGX8jHsIaiUwXhGzvqTmYq
	0x0t2OkJIeOjnFXF7UmwDTqaLsDpP9jC8Br/rgvamHsmR0Mv1B56Diqq7ACS32IeIxuUSxv61g2
	Ha2g6Uvp81GWxwtDeIg2WBYiMzp/9xJK7XPeogU4nx41+SXpqFwnH3jSUjTGVQcGhBMoj1XZcvB
	v8f/wqh5QawG2pA5UViPZUFcfLW+VQy6I/rN+jRFKnrZzNYWgrZNYC5bZRMFWNPpu80GyMzLdgi
	V+CWzIwWE5HvzgO8wNNhv5JDdUyP/jLAIVnD0/d3lgAgin4ryFLVWTkS5+H/zBi+6oNXHyTLNum
	POhHT8M+vGk1cA5IkKTrHNlfqBqc8X8toPoXP24QPoyo3tfJq+51jsKb7PHSbvJzTuHZFEzHba/
	4x9SSWJo69OLBb8Nqlu6hn10CrhFaoIXLZtGnKC19a85VUZKJe7pVw2RPpu93YOgC41uNcZhONp
	raExxAhWXLue8sc2lB4dD0vUmBZ4
X-Received: by 2002:a05:693c:88d5:20b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-389bc3deab7mr2775375eec.34.1796829011846;
        Wed, 09 Dec 2026 07:10:11 -0800 (PST)
Received: from operator.. ([36.255.89.1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6bacesm10318161eec.13.2026.12.09.07.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:10:11 -0800 (PST)
From: Ashutosh Yadav <yadavxashutosh@gmail.com>
To: nikhilgtr@gmail.com
Cc: andy@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dlechner@baylibre.com,
	jic23@kernel.org,
	krzk+dt@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	nuno.sa@analog.com,
	robh@kernel.org,
	u.kleine-koenig@baylibre.com
Subject: Re: [PATCH v4 0/2] iio: magnetometer: add support for Melexis MLX90393
Date: Wed,  9 Dec 2026 20:39:58 +0530
Message-ID: <20261209150958.21237-1-yadavxashutosh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260627095519.8377-1-nikhilgtr@gmail.com>
References: <20260627095519.8377-1-nikhilgtr@gmail.com>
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

Hi Nikhil,

I am interested in working on support for the MLX90393. Could you please
share the current status of this series? Is a newer revision planned, or
has it already been queued for merging?

If you are no longer working on it, I would be happy to continue the
series and address the remaining review comments. After the core and I2C
support are settled, I am also interested in adding SPI support as a
separate follow-up series.

Thanks,
Ashutosh Yadav
