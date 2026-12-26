Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798299313;
	b=gdhb2LLpHVop2GQWJd3Hmnt/Fw24KO1iXtQKaXOw3PBScCYt/FbYoLX8TOhDAXquutU9
	 8AQAIY8OZMyl+CfI9ftpM0qgGbS2s9BQoNJGGjxCE2P3C0bY1/6lzPiF+oy/ps4oIw5T1
	 JfZOv8hexAfyrFCk5LHkHPC5T3FOSRdfaN2v3IhnHgnpxD5b/XHqFLeSK/gLBOWBg9pWd
	 3K2WDkQnBFfGFEY0p8TdRmhfLk/nYzcS/ny4R9FGCvsr/dnpKXU47l5fAoX0t8uV2HsYo
	 WwRdVfpsn7oV+3Q/zbIn2rZibLQTtRlgy98LUtJ89VNtBJBabsnl05LqKhWS8g3mpkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798299313;
	h=DMARC-Filter:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-MBO-RS-META:X-MBO-RS-ID;
	bh=LACkY449gsCiqOg4BdDT03h+CY+jYvxDLZhOsvFpqPo=;
	b=qao11Mv3g6X9vhENn1cH96sVoG3JoX4gz1UMgIxD4A4jUjGd9kdKgFuIrjUvcZXwN9ZT
	 SsohYO/FGaytDmwumQfSZkm5AMYQC7n0aua8nlCMbw0hn+xa2pbybB59duHKkqgZ/pfiR
	 VYlKrcLNg0UJK7gstQFAr3YAHNAtcTpkGwNmfbF0s2rSjKqF2Ju6zSgwrMe3UuGG++BaW
	 B6uW+p5HKkoUFVTETJs5N0oVqtMnDIwNHH3XlvHILsZNH1BrJxCiNrxKetjBd+oi1GEQT
	 hOdfZCb0W5OXzm8X7S4XbzjYiNSzB9nlhCcfNI3ewIt2uE7I2o3sk9Z9sOHIZS7Ga8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=XaBtRnwq;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA083606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 15:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA083606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=XaBtRnwq
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jxRVt4mWmzKngh;
	Sat, 26 Dec 2026 16:35:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798299302;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LACkY449gsCiqOg4BdDT03h+CY+jYvxDLZhOsvFpqPo=;
	b=XaBtRnwq9BTAP59QrNRqhl3c9DHNdgHC+2O9jAYaXgPs6/YNMAN1zRoBkFDKJpYA9Q6O8j
	L+gD634wAT6t600VFBGEtfoBdInXklK3tKIbZHWiJGXURubs2Thy8dvHZYIB1mupYEQgzg
	cSB9oEycoqDkpEdYUIm8jBVZmslhAe4zhyzmIQby/kO4ncGncBpvNjC7sY8gpYDlI0aIQO
	Nc8pVoTK5FHkqxO111AWRKbH1jKfKTsJqtI+6W7s/XRF1So1M2ggSx0wXwFlyJfJveKIwO
	qAr8zd6Bd3frQYp/jPbXxMBboTbaiBXzJhRHCcAX3redDd/49hHMh2j2hqWsAg==
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 23:34:53 +0800
Message-Id: <DNURWAIOOOJA.3CNBZKAG41VH6@mailbox.org>
Cc: <devicetree@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <sophgo@lists.linux.dev>
Subject: Re: [PATCH 1/2] riscv: dts: sophgo: sg2000-milkv-duo-s: Fix pin
 power-source voltages
From: "Shuwei Wu" <shuwei.wu@mailbox.org>
To: "Inochi Amaoto" <inochiama@gmail.com>, "Shuwei Wu"
 <shuwei.wu@mailbox.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
 "Chen Wang" <chen.wang@linux.dev>, "Joshua Milas" <josh.milas@gmail.com>
X-Mailer: aerc 0.21.0
References: <20261226-b4-sg2000-duos-uart4-v1-0-a3468112b067@mailbox.org>
 <20261226-b4-sg2000-duos-uart4-v1-1-a3468112b067@mailbox.org>
 <ay9xeauoTp0BEVG1@inochi.infowork>
In-Reply-To: <ay9xeauoTp0BEVG1@inochi.infowork>
X-MBO-RS-META: q9ywjijq987bh9rt89pbxbri8seeoehd
X-MBO-RS-ID: e39dc965f3898ea5464

Hi Inochi,

Thanks for the reminder.

On Sat Dec 26, 2026 at 3:52 PM CST, Inochi Amaoto wrote:
> On Sat, Dec 26, 2026 at 01:49:40AM +0800, Shuwei Wu wrote:
>> Fix the power-source values to match the Milk-V Duo S v1.1 schematic,
>> where VDDIO_EMMC and VDDIO_VIVO are 3.3 V and VDDIO_RTC is 1.8 V.
>> This avoids a voltage mismatch when probing mmc1.
>>=20
>> Fixes: 66153532fb18 ("riscv64: dts: sophgo: add initial Milk-V Duo S boa=
rd support")
>> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
>> ---
>>  arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts | 14 +++++++-------
>>  1 file changed, 7 insertions(+), 7 deletions(-)
>>=20
>> diff --git a/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts b/arch/ri=
scv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
>> index 78a257839f6f..99169198b859 100644
>> --- a/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
>> +++ b/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
>> @@ -40,21 +40,21 @@ emmc-rstn-pins {
>>  			pinmux =3D <PINMUX(PIN_EMMC_RSTN, 0)>;
>>  			bias-pull-up;
>>  			drive-strength-microamp =3D <10800>;
>> -			power-source =3D <1800>;
>> +			power-source =3D <3300>;
>>  		};
>> =20
>>  		emmc-clk-pins {
>>  			pinmux =3D <PINMUX(PIN_EMMC_CLK, 0)>;
>>  			bias-pull-up;
>>  			drive-strength-microamp =3D <10800>;
>> -			power-source =3D <1800>;
>> +			power-source =3D <3300>;
>>  		};
>> =20
>>  		emmc-cmd-pins {
>>  			pinmux =3D <PINMUX(PIN_EMMC_CMD, 0)>;
>>  			bias-pull-up;
>>  			drive-strength-microamp =3D <10800>;
>> -			power-source =3D <1800>;
>> +			power-source =3D <3300>;
>>  		};
>> =20
>>  		emmc-data-pins {
>> @@ -64,7 +64,7 @@ emmc-data-pins {
>>  				 <PINMUX(PIN_EMMC_DAT3, 0)>;
>>  			bias-pull-up;
>>  			drive-strength-microamp =3D <10800>;
>> -			power-source =3D <1800>;
>> +			power-source =3D <3300>;
>>  		};
>>  	};
>> =20
>> @@ -74,7 +74,7 @@ i2c4-pins {
>>  				 <PINMUX(PIN_VIVO_D0, 7)>;
>>  			bias-pull-up;
>>  			drive-strength-microamp =3D <4000>;
>> -			power-source =3D <1800>;
>> +			power-source =3D <3300>;
>>  		};
>>  	};
>> =20
>> @@ -152,7 +152,7 @@ uart4-data-pins {
>>  			pinmux =3D <PINMUX(PIN_UART2_TX, 5)>,
>>  				 <PINMUX(PIN_UART2_RX, 5)>;
>>  			drive-strength-microamp =3D <10800>;
>> -			power-source =3D <3300>;
>> +			power-source =3D <1800>;
>>  		};
>> =20
>>  		uart4-control-pins {
>> @@ -160,7 +160,7 @@ uart4-control-pins {
>>  				 <PINMUX(PIN_UART2_RTS, 5)>;
>>  			bias-pull-up;
>>  			drive-strength-microamp =3D <10800>;
>> -			power-source =3D <3300>;
>> +			power-source =3D <1800>;
>>  		};
>>  	};
>>  };
>>=20
>> --=20
>> 2.55.0
>>=20
>
> I think you need an extra check, IIRC 3.3V and 1.8V pin have different
> drive strength. This means changing the power-souce may not be enough,
> as the same strength value may lead to different hardware strength.
> Please do a double check. Thanks.

I checked the pin groups against pinctrl-sg2000.c and the pinconf-pins
output on the board:

- emmc_cfg on VDDIO_EMMC, IO_TYPE_1V8_OR_3V3, 1800 -> 3300mV:
  Before the fix, emmc_cfg failed to bind due to the VDDIO_EMMC voltage
  conflict, so the pins stayed at their hardware reset default of
  reg =3D 2, which is 10800uA at 3.3V. After changing to 3300mV,
  drive-strength-microamp =3D 10800 matches sg2000_18od33_3v3_oc_map[2]
  exactly, so the hardware setting stays at reg =3D 2 and 10800uA.
- i2c4_cfg on VDDIO_VIVO, IO_TYPE_1V8_OR_3V3, 1800 -> 3300mV:
  drive-strength-microamp is 4000, which is below the minimum of both
  sg2000_18od33_1v8_oc_map at 7800 and sg2000_18od33_3v3_oc_map at 5500.
  Both select reg =3D 0, so the actual drive strength on the 3.3V rail is
  5500uA.
- uart4_cfg on VDDIO_RTC, IO_TYPE_1V8_ONLY, 3300 -> 1800mV:
  PIN_UART2_* are IO_TYPE_1V8_ONLY, so sg2000_get_oc_map() always uses
  sg2000_1v8_oc_map regardless of power-source. 10800 is below the
  minimum 12800 and selects reg =3D 0 at 12800uA.

Although the hardware register values stay unchanged, I will update i2c4_cf=
g
to 5500 and uart4_cfg to 12800 in v2 so the DT matches the actual table ent=
ries.

>
> Regards,
> Inochi

--=20
Best regards,
Shuwei Wu
