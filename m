Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794145;
	b=1pkV9H/rLpoDpe3lrkX5kbKbghLAN2BGKoI7FvClpBVxZCpnJ5Stk4SXSVMG3+Vtl93H
	 pAoW1zXqk/WkbsizsPSn7fLH+9ECkXAytLYofXyU8WLqeUxiXsqpSUe2qaLhQrP5mXXC9
	 MIM8bEW4Q8+0iJ9aDQiga2vX+LZwP1aN0OyIzTrPaoq/I529xdrGFeSkfD2u8yiZOb3qe
	 uolXfVdvfsStI480n/4eWweUKtgHW+vhAn0vHsOSbvAw4Wq6DOpJP0pL/FEnbuSRWv957
	 4jKl4cGo8wbivERDrBCNZ/JhQBjCZ3w7CH8MFhMMQWGgkDe7CGYg4NBg+pBrxl0Sd/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=W8udsNZZGicQijwBR4Ymy9h0OAE8Hju9g//SlwJ+d5M=;
	b=ozzIYRj9zIhgdhoVBv3n1yT8doPQyt624davwIBaXT2Idfy5savdkyFLnwDhiXUW44of
	 74cuaWw4T/PuVWnOAYDv0A2LrwLoHTnYcAFl5lX2VgDprcP4GsEMs/bJ/MwbYT5ysaDLA
	 VXZ81AHiHP9WJrCo1/KaRCyaJYjOY+1qL3WYMIg/jWWaTjEVOxHskpTgcWeJ9lx9rt02Z
	 +oL1NzfmFR9c16qgndfEKvmduLvLJusqGqZV4XPptM+PcKOaMia9eMcUoKTLYFf1FjNqy
	 Zuq7Wmdw7Q/ZzkyO4pEmbDQdhBWj6yfu9R6KdYj+UYIqstYs5xjhVPPUteffchdeD4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpMKVtT0;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14025606A31A
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 19:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14025606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpMKVtT0
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ebd4ef7f83so512772f8f.2
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 11:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797794143; x=1798398943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W8udsNZZGicQijwBR4Ymy9h0OAE8Hju9g//SlwJ+d5M=;
        b=jpMKVtT0ZrbGmZcBMUFlxOFubnmqOFywBNYgOLUtTFXqBWfFokEJAXWRdwcmyLbGNz
         enqw0STSVYckpi+qkmRiX0Tf3rlEt745FIh/xJ7IkxLYMwAFP9yQ8wZMvKdZEGIkue3J
         bIp4Obwmg7Xvbnf7AY4HiRSU0zoX6+DcMwscX0gfryst/mdkZ5JGpyDiS0gOd97TDdZI
         //JDtkidNYm1VJkUO0OI/Pz6bH3X7hQ+JTo781fVSjAnZyB4JIDnrjZmSn7Oo0PokuOS
         UbzWyRhLcVY/IcQaXW8DZAN6nUQ4mj/lBz1LRNrchFAzMd8UCKuqnwGLDKRYUGH5X6xY
         u1tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797794143; x=1798398943;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W8udsNZZGicQijwBR4Ymy9h0OAE8Hju9g//SlwJ+d5M=;
        b=S4Hm8OVlneHQOngWj9JJpHKwmkn6e9zSno5LdNCeXi4HdutLLTM7tG6hN3nZK9SpvP
         n0GyGBwLT2VRGvJzQoZz2IACOysfffsPfek9i7iNWxT2ix2K2N0hyoju7lO86C+79Jw8
         uXVBf5pKxQvIORjm8OIGbdreNA12bNy8dBWUeNUysE82goc3GD03wpyb3B1pA85Sxxs0
         tPrywONx7YhgAwxz2JTAozJ/JKAspeM8TL57W/jvDVvAx0UoHo/2fEx6FB4K3migr951
         RBH/eMaWj9sTmHIZlXTwUzQc8lrV0D6ClvhP6VnoHRfwaMqki3+2x2hgwvORQsmY00kA
         6fNA==
X-Forwarded-Encrypted: i=1; AL+hErHoj4DcqJdX5AZj7Ncg2fUfl41AfOEMmPhA+uWGWxDmnUI4mDfPavWdD5xGLLxa7U2N6Ae4YRApbl5D@vger.kernel.org
X-Gm-Message-State: AB4q+uEpjH/rX3NFC4WcYHzLsrO9ANwWW73oq8v/W0PdLdcxmWrZmqjC
	bxHfM8W5cppNDuPDlS8udY93klcmpsGIDEc4dOStpS+P4uD88MrWtkEk
X-Gm-Gg: AZFdTZflYI/8ng4x50pPd6iLdjj2tYPfCOIXJbBOjOZh858QZAi1Tsxcsk1nH5uKrkL
	vgriGbluglMpL7rRPrqt/Tv7ZrCGUrL+ScZXVgDYi/n+S+Vav0A59dQie0SZNMJ3RGw2H5swBfe
	AvT2Or05+K36bCihBVXB1Y0Hb6DccnJo/O2uwnhzp5OtmXGJnX9OEiaZkDyGIZtVcbo8c7qEO9h
	UddOzewpPElJtfNXDw6ZWiiJX215neYnlqc5Hj1xxfa8SQu9OTZKOupCr63pTNYDFy3TQeFQTnV
	o8Q46Z21lfPhbbKP+F6UIzvhDhtIpQZNSFUbe9UBfvN7U8MiRB9bvtcK95P0zujVjbF9pQHnV0M
	ZZtIaq2mdonYfyGs+e73Jjq1ETayvtDhFvXaajAcI0YU4hDdnEXMebZDOahyjsdPG3D7pv8TeLT
	feIh8aRuPI6gWLc7ZpHwwL1IBEXKJfwgqyzDZ1IRrxY2tRDkav++BByNzaWZaDuzfMYVoOPSRbA
	Fc2tUBJHRXydaBRzoj/F0/kCb9TRwFkrKMrTfPpSuMKZ+ehrhlYxI8bjiTGxlMcokUPf5cH4G/n
	mRtcxXEKjrQJLEqb7SBuFPrcU+W2aHF2ySravX/h9SC2fdkEMtiIlk0x3a+imO/blp2OZInHy40
	70ZgQoQRXTJqV/rQJq9YBMu2WFlDM30rzh5s=
X-Received: by 2002:a05:6000:4388:b0:4ef:dfb5:d650 with SMTP id ffacd0b85a97d-4efdfb5d8ffmr221533f8f.2.1797794143318;
        Sun, 20 Dec 2026 11:15:43 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm12151224f8f.53.2026.12.20.11.15.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 11:15:42 -0800 (PST)
Message-ID: <252a871d-4fc0-4657-82fe-a50cae8f8938@gmail.com>
Date: Sun, 20 Dec 2026 21:15:41 +0200
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/5] clk: qcom: Add Camano GCC, RPMh clocks and TCSR
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Taniya Das <taniya.das@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
 <a0435d6b-ac33-44b7-bb39-93cce8bf983c@gmail.com>
 <20261220-celestial-shiny-cat-7e18c2@quoll>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261220-celestial-shiny-cat-7e18c2@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Right,sorry. The tag is for the two driver patches only, 2/5 (GCC)
and 4/5 (RPMh clocks), not for the bindings.

Best regards,
Andrei
