Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900901;
	b=1peqkK70ucVTzhwrMzkpgufVDKAaQKsM8uo0D3oqn9KlWC+6h8OgLrV8mFy7PoZj8xZy
	 zS5NtlhldbxddcKswlns0tk/1p1NHg/O88P/wkYu3IjIK0nVv6sO6otlYnj0jhen78+ii
	 ZiwsgktX+fQZ+sMqUFafuuz7S1MuwK+faKEbZa/TfVHrojNHkycZWsz44VCnYNZKsnsbP
	 aoqR44A0LUodUUyIxl8hiIX4eaGJwIxPnn1ENcDLJTlnvOOtqrELQUvtYUjCka4XryKdc
	 ao+Qh11NXHNRlGkH4iQUwSeq+q/Lk2VU9mTLov62BXaXLRiVgl92iiN9ViXl8HGJR3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7wJrCK2jE+IahX8tdshkQFrQwZAKWvFzxEt/RVxyA1o=;
	b=hl1J1ktEly6N4UaF6nE+v8rrIzvDhqb4KKgf9IH5VEcGL6zR6UxXzuLCRAFkx5J3Kf89
	 DlcadqNiCb5QA8SP1VOoJ7FfDdAyrKVuKafGsxqLT/64WDXfxjDR5NdzmykWx02Z4bY08
	 lPoB+2ZDfOO7Eu9NHD0vRsdDz3/UBhj0ptQlriAlrGr1ztBC35wKAYTk0rPmHxcbG/1uc
	 D/94LEnVN794HluSxSqGIs3M87jnNGQB01J7sHVlEuWBLPrvUt1yZpIHvFtxje4Wntqf5
	 biH0pqjKWQkeNu4qfnrlDiqj3zpDuKF55DhQ3Zvt0k1X5U8P1MN5CtXW8n4QIHRLx3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TCZAI5bc;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7E3606A682
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E7E3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TCZAI5bc
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38190551625so3098238eec.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796900900; x=1797505700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wJrCK2jE+IahX8tdshkQFrQwZAKWvFzxEt/RVxyA1o=;
        b=TCZAI5bc2wRxnZVmy3yErIrt53et29Ua+DG+/X4n0oDm2Tso88Qv88wi+G+7mdYhRL
         oeooVfbdXYcLcp8HwrGYaMQenZlfTNAlN60GB2kAVY79KuZVbNg6KNa3cUtGX5ZkFg0f
         7uNgPbASaGHNqdbMF61aXrMEgEHfS+90PhJQZXZF2q3qB7XpVsnS/gZ0FxnBpyHHSwBS
         FwKnY4muPBMQA+NtOUjuzbRy9tXb09QZ6EmzIyhBqlwgzL0S6LnKY2zXNXnDsQ3ykAaw
         x7JrZhHX6y+1BxnXsrKOCIGs55WE6DgVwK5YKvCOECip1Es8Y9gpsDvADO12A6c/2TA+
         v6Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900900; x=1797505700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7wJrCK2jE+IahX8tdshkQFrQwZAKWvFzxEt/RVxyA1o=;
        b=JC0RP3VIvz3aLTSat3+5ufYd1cIzCPgQcABX4GN+BtZg4aYmGXnRKjCia/sRYjPIGd
         HTf+rM2q65R+PZJ/gAoPbhE8a3nZFDYnkZmxYpIY+E9cCaSqWumcbthGEKKy+VNKSWOO
         uk+DeD46izsIZe9BCb6Vn68zJIpAtVFOrJLkTiuD5MZe/ICxaG2ZU2wk7qXt62xFUl0y
         ADm8aGx9vRRgu8u8ZQYEgAMdI4kNonhQFgPXJKk3wVTn0RFZTDr1ASbho+3LyIC98VnS
         bRFvmCNNEZMHHyMDMttx0hrrLj2MVAYfW6wj3gYioRBe/MjUidUDQ5AiEKiQH8mecDmg
         YYQQ==
X-Forwarded-Encrypted: i=1; AL+hErESUUlnAVgVN48x4HSItVV/w5RyIAFTlQzrHO0xWlenuNhFNn70SaV+AzHL9dKTIMDq74A7Ku8m/x22@vger.kernel.org
X-Gm-Message-State: APuU4Z8whHLFem9IrjZnqWBxJM1Xly6EPLJVeChPgKdCPYyn8SxbmjHA
	AiOAmvkZSrW+7JR/nDBpKLTONZyqMOAXV4t+pi8gAuNTAUlH/EFhpf2f
X-Gm-Gg: AZFdTZcwZ1yxhntUEQsTzUbSGN+vCwwTAxjOcn5dzWBjB3+9d7UzE98FB8R9z5zcplA
	JoFZQdniUeHWdaaJF6XXkf45LNpI/NpgFMJ7wLiT0Wjawv5Wsn21kZKVtp1nbboXfe3XW+5/icy
	H2Xd3bqqm5fGNjC1mmkN9byEB6S63CjElsbD21FSH2qCk1iX6JGflbVBom5tE6/xC86C7f6l3BQ
	qB4/D8VewkrDgkZMYguK9WBebsH5GrJ28UyF42PzPEhB6IohHWPPjjhuZmDZYzYcWoy0jAoeNnW
	k/JQFgHmJeqMiI9dDICkwybBGfjpESkNZ9TAEBD3lNAd+ZMs186m0vyWEgm2+tAxggBZwjSmPbI
	Dhk8Zs4izTq5PwtN7lmFpSnZ57bldQTbZLamw2bsQxzknu0hrmtpS9ncIGTc4DD6ee7+3o8AAXO
	BUayr/FxEx8+CheDc2aJbMAQyLMDVWijPEDgQx8gX/5OrfL9DzmLaU8sIBLlQCHXIqC8ip1iImA
	5D3bBX76zpWDDkMYmAEAO5maUP6DRzx1zdg1fadEpKEjnjB5ti6tp27QwdTg9yLadtJrRjtr+pV
	ZE4zvLGs37WtmcP8zTtYy0xpuPsdQIj2kF9DO+7NfmzOBi4GClaMUsTkm7gs58dHYAlzDmut6H1
	fXU6XTfSMqlfl9bX9di677e4IiXQUdyE+a+rpHfzKTSYhdYur
X-Received: by 2002:a05:7022:ed07:b0:1a9:cad6:5b58 with SMTP id a92af1059eb24-1b5fe88cc4fmr4965925c88.39.1796900900445;
        Thu, 10 Dec 2026 03:08:20 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6a2b5bsm16197035c88.12.2026.12.10.03.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:08:19 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
Date: Thu, 10 Dec 2026 08:07:57 -0300
Message-ID: <20261210110758.24517-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-gleeful-cockatrice-from-sirius-cc326a@quoll>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com> <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com> <20261210-gleeful-cockatrice-from-sirius-cc326a@quoll>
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

Hi Krzysztof,

> So are they compatible or not? Does the device work correctly, when
> bound by d1 fallback compatible?

Not reliably. I originally kept the D1 fallback because the A733
shares its register layout and basic PHY configuration.

On closer review, the intermittent USB1 enumeration failures with
the D1 SIDDQ/reset ordering and the need for the OTG bus clock on
PHY0 make the fallback unjustified.

I've prepared v4 without it and will coordinate the DTSI change
with Alastair.

Thanks,
Vinicius
