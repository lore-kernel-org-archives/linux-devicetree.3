Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266037;
	b=zFqT/napVapD4u/hcj3cdzQQu2KevYVNkA3Ms5sFGy3eSYHGeakdZGdtSwCzdRLkw+eh
	 eq5Q2SdRP2qDtK8Q2hPPydjTq6caMr4XxOrWk47YonK5lnPS2l+CGvj4R0nsY3Bo3/urQ
	 RHy7OVVzp8HLo7eM1qcF1fLtLCfu+ImxngVDHDLPKLejE9+J+by280bBr8876vZCDo9Ew
	 WV4bb9XFbpoIZFzxpcw2DeN9vKx5uuH5Pl5lb3qIZ1iUolT6b7WvfK++tBTY3RnlZVyBC
	 aAosHh09yr0rEqden64/hDtc62Z8s1eaKhH8hG2AmAWGuzVaB1EO2AvI09dLZwA7y5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yyfk8X7hQAsUD9G+4fe4CzUE4boCyIRsCV8/4Z21Gnc=;
	b=okS9xQSbuuKRIlgswnY97zcTf/xgZLbM5W3CPBXApOORanGsEJyfYptnXnV9lw8590CJ
	 yPm3kOwP1x2ZhUopW2DYQxiVy0mgWGbsuFrCfukKeRTwYW19JqQ2RSsZBNozWuZMvheHH
	 g1avc9O3a5iDFybDqw/RYC1dyM3hOHrXZD2B+AIdIfucbf9QUF/lasluxUSjCYr8LsET1
	 oNzeD3tmAby09WJjDL5HpAtwG+uKNyFOxhHNS61E7rnFuqPWKiNH9oGrubgNXw25n/CCX
	 aj+ss/Md7PSwCvtihZ4kpbuBLrAjYTn5iF5sdn0xyCKqMIymalq+HS3kYStITQk23ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f7W08Xcy;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F62606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 16:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F62606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f7W08Xcy
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1506476f8f.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797266035; x=1797870835; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yyfk8X7hQAsUD9G+4fe4CzUE4boCyIRsCV8/4Z21Gnc=;
        b=f7W08XcyyGRjbg0uH3Htfz7Clv5yKxDvrRQjFWhozQktLfsJwvh9W5n/+FOkrOiTho
         UlKlm/SYDluedZG6JjyBNRoQAVGnQmBQeN6URK+9fL+iw9IUu/7zUFRcaq+MAO94XiTc
         tuP1qRsd48QhlyobVWKf/qtj2sT30pc07r5XIqnDgx3CCRfjpuZyZJ9oHnjI7AHSEJWF
         WWDqeoK/5k+Oj3WrjxGfW9511mqkPc61qd5DLDVcZm7itKl0xLHgE+9qAkKLamLmsplS
         cnpz+szlsOn7aUHuSbXls9aPWjr8TOOLQamZZzdbWD3FvtXiiJZQ8osn7pqLhXLjKsTi
         lVsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266035; x=1797870835;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yyfk8X7hQAsUD9G+4fe4CzUE4boCyIRsCV8/4Z21Gnc=;
        b=iog44BVsS6uiDf/chjVR24fcR3R80LiaE9Oy6mkDw0/JCZSrwIjZJwJB1Xl0J4o5he
         vPKJrS/UNeydd3HyeXs+uT27NsiKRZFwpTJmz6h8GwA9DqKA8uByZSwWAkcG/YI3zpog
         ThHrA04pYLrf2vHIjYQMZ26/8c0k+kx6hmcneH0+TnP5OKzwzbiu9D+hsAxQ7MxbQUH8
         2Hd6fcFh3Q5vARvGg9zZE/67wwonN0Pu6Nc4gaQJVjVXIamZKB3WBnCVKRmbDXpZ/Otd
         nNghcFKgsJ9kdrYYMNArwkcyfLdKq+juzERb1me/9PIUb4PrVden67jfrXS7nl93ZoP8
         9BDQ==
X-Forwarded-Encrypted: i=1; AL+hErFVu6TgrvL9chBSuvPED5VUKlVSwUFJBu1hEc7T9nPdht7gzCw5BY4c9qUFmvJh/bSUf0ry0g4BiW7f@vger.kernel.org
X-Gm-Message-State: AB4q+uG21WbIs1h5kR82vQlM2TfRveCYOxDmGT2fglDuroy2GKV/b1ox
	zZWdoiqeUSd+Vs5xsnj0SVT5yU4pJo4tcpR9sRG21xg34oTo9/lUp5paj5RSHQOd2bA=
X-Gm-Gg: AZFdTZfay6jPUC1ErQ3uqdB78qRck//DJaSJG/okIrYGD1PdkmdzdI6swIsDc7EbuyS
	ktXiZYy05LpJiccuUJmpgX4jFBrmffoKD9Da55y72WcyDXnplmHxYj3wg2cOHuvi88EyrdOoO4X
	PnKNpAoGoD9NSOEbpkvtcfzBy5f3hO5jiwEzfG1/m5AatsovgyV5NvzMWBMrSaJAcV4rTaehOCb
	9BD0NjrShMNsvK0DYr9yjXLfun72v23e0QCgM/J38VQcO7fwtURg6KV0Xe3NrlO6rzJ7yPa68Z7
	CCbyDqb13evvUD293fBXFAq3P4TtraJHQhQmOmIz6gJ9khLMw4Qc1nXQPQaJiziVVVcHidFS09u
	K8hd8lEbjb6EM7wRZj9DsuZQkMKqAyjJ5PqRKgg/8+iqQ8JVHegknFVxEUS3qY1AWIjjD1gZLVb
	VnEVYvOcQnQ1k9Cdl4usZ+0PuYLr/TFHmFztK4DCl/lpv4SrZjg8jolviW8sHH9TaPrf2H+qG09
	/n52baMw+4qTbyT2TNesB2GjOuUb4pJjahdhUav4dTnkDPsFHnKDGUNyjQcyTjbbhftEz8sM0+9
	K6zc/OzirbSCyS2QsjBYdYUfcQS1uEmWW0LIdW4RvlgL4QA/xMp17aP+9CbK
X-Received: by 2002:adf:f948:0:b0:4e0:79db:232d with SMTP id ffacd0b85a97d-4e4e7eb20ecmr9949122f8f.37.1797266034687;
        Mon, 14 Dec 2026 08:33:54 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm11048805f8f.37.2026.12.14.08.33.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:33:54 -0800 (PST)
Message-ID: <45b969aa-be32-41c5-aec8-fad767fcf46c@linaro.org>
Date: Mon, 14 Dec 2026 18:33:51 +0200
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
Subject: Re: [PATCH v4] arm64: dts: exynos: gs101: raise critical trips
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Peter Griffin <peter.griffin@linaro.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Juan Yescas <jyescas@google.com>,
 kernel-team@android.com, linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214-b4-gs101-critical-trips-v4-1-83e9ff755291@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261214-b4-gs101-critical-trips-v4-1-83e9ff755291@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
