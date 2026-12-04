Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416304;
	b=bZ0jc9p3YQYTujOVeazQI0/80coUDENVF9qpAxIg5xDF9GtKW7WK14Wf5wub6EnLOsZ8
	 19QD8jI9vhvnpF8y8GAKuMavMJ/8vEca15UXTqb/sOayZHOxQEXUOW05E2JXqvVbV8s25
	 qUOsSuw6mlDZBKa43qbRQGJyf6cDBgsib0iVK/RK3wBnJYlEonPn4b0e914JQSF27AK3j
	 +bHDbnkqMBKy9xEgDFQBeZj6I/Ofhd1IAlZm6PnwnjsV3IVlq+fHLzLkNXubinS7un75x
	 3wxwKz9xS4xsYxidF0hFdNww4F5qcWjYsmz3ea+TeC/nTICz9eVOJ0fwmgtq7wu75NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eN9Eu33tHbl72Au28EywwghKCNJzBbTJPDzFU42wBZo=;
	b=UNVjANlxEuMK6V/D2GeIzASW+ofUwQF8voLdFbCy8rrmJCYzQXxbImHs7EVVWLMySmm0
	 HA1AujnQPfcBkj7GOms2cczl6yiiA8iYTEkGYcd8YMsEIN0U8Y+b8jfb56ov6j/3lgDyw
	 RfcLpz70pUCIopjp1sVOh+Abg/4NImGLz7PNotq95QUDLL3wO9ZAN6rKf+NfeppNZxEiw
	 bd1Zv+2T2JA5yWfDyj+pJXvA9wClctSjrvo/t/tMY/aNmBBg3W3J/NlDVnJcEirQehP+R
	 bYwuLzKPjk3aBkBLEqBhdKeRs3qgAaGWl049/N887jwyZ6HFCNbGoG6797m+0vAAYYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=eWpWASVu;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3749606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 20:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3749606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=eWpWASVu
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-845788309b4so584033a34.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 12:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1796416302; x=1797021102; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eN9Eu33tHbl72Au28EywwghKCNJzBbTJPDzFU42wBZo=;
        b=eWpWASVuAseN7ZaD97WS1LRpvUIT4jVYCp99AFptAj1Y5tlIyjAprkeyKBCtHdFTGa
         N/+3BMZUketuP8ACoQUrIGOvceAVAC07tvgfhKl/icafafdi0fyEes5bwj3UMZxnfc3p
         /qNNt0Q4wA5RBNF5bi3YgkBYU7wI18X5Adolc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416302; x=1797021102;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eN9Eu33tHbl72Au28EywwghKCNJzBbTJPDzFU42wBZo=;
        b=WE4OhmthZ1T2IjV5kLDIrXxGyQZ5VBhdmPzrS1WStMHSZkTR/HOEPby+5YYLwPmuqi
         Y7b/yZjWJML5d4ZyvpeVmDq1SdSP1D5C4LlkdRjrE/p1DGE7Nyzg3UjVH82tH60KnlcD
         kUlR/jweXC7Dh03arMMTD2fg5Ngk/BN98XnVTUJXlgSbrj5w/j3gngtyNgIZYtsIcN2D
         l/mLJ0kgVtmpUwaBDwC9RUsrJCotBx9uC1m65kxozrywcETRC9eXdwXDKhzNi6oW/xWp
         H81rYA4SdRCmNGh0kEEWCGYM/fEemM6+gCYlpW3pdn/2LRfv+7CzHO+WLaFjUsI0A9Mu
         1Qgg==
X-Forwarded-Encrypted: i=1; AL+hErG/G+6YVT1Ca4Y5gjWCvNCJRTilfHvwh1GRAIsdoTJ9ITZR0MeI5Cm7lwIwR7wpFXzup+Ub+QnCVTgn@vger.kernel.org
X-Gm-Message-State: APuU4Z+BVvTGmVMExW8MHf+QD3qq97iEQviCsFN7Me2wcKbWFmWZxLz2
	xSm8aSGrD+wv+CmYhOvYtFEuX004m9FICqofnBCoIai/MwMSPN1fafwVJ95NG+LFng==
X-Gm-Gg: AZFdTZd7BJIwU8QNKVtpdu2EeUAYPlrmWu3uPqHodybfVssbYI3kn1qXd47lltAzqz+
	kGOtfkniX0mCaElfMgCnUbIOBJQsIdos4n43Q1nkvA3ZlLJ40HJ+1tAdGzJR/Cxi4yp2KfsPC0S
	phTL6zgy6S+pEtrYdmfuay/fMzYwozZcCRlmKA8DqLetOyCQNphStS7mwHbxeZQJ8m6sVkv1VB4
	AA64JkiXn45HYZMCxX29wOpTHquIHdcb13tILYERO9K9fVdduWTVLqP9GHXvuufjGSQUlalm/Mj
	N57c56bReyihkFvpHpz4Hqslx1eupRy968Pp9/a/Rw/spec9xNM0a5jKYOy/FZdXX2/eSSdA/w8
	K7qDxwgC0g6u+3CMKx+RMmyPlvJHYogtIG+qRsSdUc1owPzaj74rWduJQ91eGZD9s8a09X75tfX
	p+rIE9hKAEl3e09rwJqjj2Ud3Pa0RN2opZixceY7Wv/d7wnOkaQMhec4zfM7dnLcydjqGxmXnQk
	1XdrYEjYPuyynq4+6152dkKwbPpkax+PmZ3bqnLyt8Gseh3N1s/mX8AYcP7CztKQYuWOB5UbAyy
	IxR9BIIzk92hDGdqveE8pPxRYQ==
X-Received: by 2002:a05:6830:230b:b0:862:c3b7:c2b0 with SMTP id 46e09a7af769-863f898c267mr4087737a34.9.1796416301957;
        Fri, 04 Dec 2026 12:31:41 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.googlemail.com with ESMTPSA id 46e09a7af769-863f815f24dsm3124220a34.3.2026.12.04.12.31.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 12:31:41 -0800 (PST)
Message-ID: <10a2087e-71bd-4601-8587-514d4736217d@ieee.org>
Date: Fri, 4 Dec 2026 14:31:40 -0600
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
Subject: Re: [PATCH net-next v2 1/3] dt-bindings: net: qcom,ipa: add
 qcom,sc8180x-ipa compatible
To: robertijtsma@gmail.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alex Elder <elder@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
 <20261126-qcom-ipa-sc8180x-v2-1-89eba621da95@gmail.com>
Content-Language: en-US
From: Alex Elder <elder@ieee.org>
In-Reply-To: <20261126-qcom-ipa-sc8180x-v2-1-89eba621da95@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 2:14 AM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Document the Qualcomm SC8180X (IPA v4.1) compatible string in the
> Qualcomm IPA binding.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Looks good.

Reviewed-by: Alex Elder <elder@riscstar.com>

(Looking at these patches now...)


> ---
>   Documentation/devicetree/bindings/net/qcom,ipa.yaml | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/qcom,ipa.yaml b/Documentation/devicetree/bindings/net/qcom,ipa.yaml
> index 38e3830512feb375572c8801e06fbb97c33d9d89..99e5464dc47e53514dc8012ecd06654789ef6019 100644
> --- a/Documentation/devicetree/bindings/net/qcom,ipa.yaml
> +++ b/Documentation/devicetree/bindings/net/qcom,ipa.yaml
> @@ -48,6 +48,7 @@ properties:
>             - qcom,msm8998-ipa
>             - qcom,sc7180-ipa
>             - qcom,sc7280-ipa
> +          - qcom,sc8180x-ipa
>             - qcom,sdm845-ipa
>             - qcom,sdx55-ipa
>             - qcom,sdx65-ipa
> 

