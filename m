Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293499;
	b=NGId1G6YA1KJaaofraBKwyQOrHAZs8w4ofk+L/kjIpmL2vY2Z2UpCKpMmgLNt7rMkP1j
	 IoAlRCP9CkV7/LwAV3nYOn6mtZtNo2+3AE05jQzNxxExk7283kmXmpddkmXoPZ7KzONIX
	 qbJUwG7btLizkipZ4uD614f/dU3DRk99O2vdduwRDq9Jzf2u1yqwUpXh529HacTfYm+5J
	 EwGibIXSndOkOHkxUFH6USBaPU67mYLkKGOP57kpmXxB/3dgedylE+sZrBriw9Ja4fKxg
	 MUyzOZpKZVaGMmpG5e7xL3y0T3XhUB8CMmyIHvqzYp0oBTwTi+c25kBC+ofqineiyXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r/GEzdiPIBTQ2ak6IjFzy2dVNzF49QK8jviha39y4vI=;
	b=bCUB0qlxX+WIopi6D+JElz1mWque4IxbJyJt1nHFiLnBBSdz9zsEkQ+pJdxiNb9LSF2k
	 Vkf8fTB89GwC2iFNacaZzdI8WuzbgNX5VsYhMok92P1FGv9YN2hkiDznN3rQiElR0+Ep4
	 BYJEIRnsHQ/fBG89BbqAyXrgxfzVa2ZGOc9vuGiYfeR9t/HO2nqQ71VebamCy7RARBmAH
	 kzfqdFuoXtN22wWkdj7f/c6WLE6OtF7hFBwBnooqAL1H/TyZlTKsDF+HVKkc0uosU15xH
	 JBhOo1opd1fLGtQtgEexqqEhxnCUWpl/TEn5uFry16uKOG71xu/Vx/0fuS10J8gDl0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G/RaqUyH";
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4E1606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 00:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E4E1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G/RaqUyH
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921e7e4b493so1288786d6.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 16:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797293497; x=1797898297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r/GEzdiPIBTQ2ak6IjFzy2dVNzF49QK8jviha39y4vI=;
        b=G/RaqUyHecQVp26QPOFRQOrOmflSzC6hx2qYnzyMAF+m3I32dDOuo4I1t18rccCD4A
         KGL4a3GwYGZ264sfc/2Z/DWobiz43VPmTpM/k0lXF4P8T0NkcAgWkua3N99GKnE732B8
         fZ1yJesp68hV2OEWd7VJ+ojv8bT5HG3nbPIKdob3u9jrAsrJKS9qOSyjSWWxPNnaZWDD
         RAlvwIXYbpKVKKaLXYQ23rd02tnhUTKtBvZVXJW0Ipp7qaQyYGvrzvxgX+QyBZ1EIEe6
         D8PXYWXU3MyIUmA7v2z3GikzzhZzI8TFkk9bgaH6rRb5viB74UOvEzluIwCRPCfA3rEm
         ruYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797293497; x=1797898297;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/GEzdiPIBTQ2ak6IjFzy2dVNzF49QK8jviha39y4vI=;
        b=h4Noqf3Avz2TWWdmv0RvOVk8F/z5CTdnCPM6TL9A/ej/ebzsDLHLUxNT7ESDvQ1O1T
         5z2pTcBxwWghD1xZRt0tmtZH62R5/l+E9rmRRijdGIzoCnH+vzhDhqLT83BYG270p/mY
         gg9dllMd64sYOlXITK6Z8Eh8q4Xgwme2fJXedIhMTNb0M+Gmh1aONUQ1/QT4axIFK0FY
         at64zNPoYO4eV03tB1MVqsgXaOSDiN0N54KaYjMY1/tDDzCGTi3QFdDGyYA/zn7Q1yFN
         aKEBu1cINiJDIkZfhF82ujefuQvHyahuvB5E/URjpOFbuWEKkfXv5EghlfQhnoqAN0xS
         WwtA==
X-Forwarded-Encrypted: i=1; AL+hErG9Bj7BPMHjt6w48twBN7abR/bhKZB3vGudNFKc11yBu7uLFXD8NIAFgHxCZPoYPatILcUdFC/zun5I@vger.kernel.org
X-Gm-Message-State: AB4q+uEXHfEuSsZ5uWGyFJNQgG8JUcbUbI8oYwtxl95jcEUwd9R3BKxS
	jC5Rmm3EYCmu0a2SBytfvhqoOcQe4ldifAJDIJ0R1XIrufTHzAessvYx
X-Gm-Gg: AZFdTZfmKNJ7yrn5bgeCSQiqqY7cbWJmulEZZeRIwb51M6NCt7uiV/bzUGy4jZYGLHg
	7RGHD0jOnVXDCx4Oeod12yhjnsgCYTinO7t2HwUoQYEGsg1ECjWXaxkCM+HZiQKXQo3/lQXgpqC
	HuOxckF4ecc/Gj3aOnSvPg3fbJMieEdV4AU4IJWPKnd1d+f05j5/vA4exCP0qy8mfIh7ABRFh27
	CuqRpyDW5XZWcSv7DOO9Bn9BVevkOvI/LxLihp4Fpgt68MawIYO2dMkVVvpyUJBTbMxoqCmgbLA
	3jt3UVzFiBExjqe6jgstc2j4/QaHMbUgMt9QubBdINLvJH6e2AqkIIGUVYTfc9s9fkWry+2u6Cq
	VpoHl8V7149iTWoI/ak/be+uyaLX6ycebfdct9ZuvUTIQ+SluRl+kJdZnexT7/HnAvVe9zCwT/9
	Dr0rHefXMvT9uIR5wj1bi1GpAsm9uYS83C5WiZRi13dUpbsaBwmqSFVGf8kPZIVpIo/uNT4AM2k
	nVd+Qig5OlAimplk/GvvSENfXdF2L1Ur6IxBYS6hNJi5OGyc7/sTCqTgiLNEzipZgXB6ykGA82D
	67Hcgw/k/BHuNN9CjgF1BG3MPv9k591mIgKNQ1o+LwpBNVh5NuCEFTbicW/wmlcfPvc3mftboej
	lEHRuZi0/DtPiifZHiOFI1l1mrqMCRFNpSiGi8x3uDdMa4ARjH8CMBTwldrJKTyOdwnDZtpfZRu
	8gdWHuXD9kN8ZbmdsXyC8=
X-Received: by 2002:a05:6214:5981:b0:921:2ac0:980f with SMTP id 6a1803df08f44-923fc1ab1bdmr153967316d6.55.1797293497245;
        Mon, 14 Dec 2026 16:11:37 -0800 (PST)
Received: from [10.110.1.132] (pool-108-26-173-186.bstnma.fios.verizon.net. [108.26.173.186])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924235fbfd9sm3928086d6.27.2026.12.14.16.11.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 16:11:36 -0800 (PST)
Message-ID: <f3924779-0693-4396-bed4-af6a0f85a2aa@gmail.com>
Date: Mon, 14 Dec 2026 19:11:35 -0500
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
Subject: Re: [PATCH 2/2] iio: accel: add a driver for the Bosch BMA530 and
 BMA580
To: Siratul Islam <siratul.islam@linux.dev>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
 <20261213-b4-bma530-v1-2-4fc743693cef@gmail.com>
 <179723614277.1816.13837966147431726003.b4-review@b4>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <179723614277.1816.13837966147431726003.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Sirat,

Thank you for your detailed review comments. I will prepare a v2
addressing your comments.

On 12/14/26 3:15 AM, Siratul Islam wrote:
[...]
> Add datahseet links here preferably with "Datasheet: " tag.

Thanks, here and throughout I will add Datasheet:
and annotate the magic sleep numbers as necessary. I took a look at
recent drivers and was not sure of the rules of how much to annotate
the sources of the numbers or behaviors. Happy to address any feedback
in v2.

[...]
>> +static const struct regmap_config bma530_regmap_config = {
>> +	.reg_bits = 8,
>> +	.val_bits = 8,
>> +	.max_register = BMA530_REG_CMD,
> No caching?

The driver is direct-read right now so it would save a few config
reads but not the sampling I/O. For this reason I did not implement
caching in v2 for simplicity, but happy to add.

[...]
>> +	case BMA530_CHIP_ID_XT2575:
>> +	case BMA530_CHIP_ID:
>> +		indio_dev->name = "bma530";
>> +		break;
>> +	case BMA580_CHIP_ID:
>> +		indio_dev->name = "bma580";
>> +		break;
>> +	default:
>> +		return dev_err_probe(dev, -ENODEV,
>> +				     "unexpected chip ID 0x%02x\n", val);
> Don't fail here. Since the register mapping is the same, we don't need
> to confirm which one it is. Just continue with a dev_info().
> Or you cant just use client->name.

Thank you, now using client->name, and changed to dev_info().
This allows for the XT2575 specific 0xc0 to be removed from the
driver as well since it is tolerated. I don't know why that tablet
has 0xc0 for the sensor. Elaborated on why it's a BMA530 in the 
cover letter.

[...]

Best,
Haipeng
