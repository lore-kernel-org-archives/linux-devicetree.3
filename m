Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798834677;
	b=gOfQQIcmt/5YWEwBCHlJvTLtPKPwgIlYbOi2Q99If2fTAdrMvP1s28ptdZVogNQcJE2/
	 DdS/VMu5STWYV9zbtUkr961fj+NLLHle4YzJpHEDmy2BV3EmFPbuEjki2aGE9UFVZtETV
	 2yYIwjDtHm3nmoibZie8LQi70YlDuqH1nQz3K6WG2m28UfzP46SvD0n7fNAdwrzs1m9Aj
	 XJ99Qtq8z416XDnTnbLA3smUzNnXJVmoPCv6e6L9NF7MPR7SY223NNl4CLm12w6VdgJJC
	 8eBaV1xbUVIjDqffMXXunsmI9/zvRV6hOeb4v6DuL+wzlDthdPkT1985pcO33pFBRjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798834677;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=EnJ17eKDaTMaSfska/qwMPZ68oGfgG4fpY+R6vR5hqA=;
	b=S8YaCedeAILfV+msbFv/ZYsVg1oLCf0qMs/m0dXvFTKcoZ/clJKq8+T9RTKSz5cVgAOp
	 9TGfhZ9lhTSWWGSo8srLzyGiC3MtxfeHnbySvhW5fq3k3Lp9XjeFpAerTKXCxpIamVovG
	 zRxjmatXbHjXrnkW+AdEKiWJHDQ0t0tEBNcc7Vtkybu3TMizH81eHGcUDkWI2QGdfpqs5
	 WAt9FVJMuRKSNSEvepVFdDD7I5OOtU1QQ0rquvJS6Oq8YZLrN2stx7XZXPB7SYBkyVEaw
	 qnX8xhDGrF3pfSDPTdGHeNhTUdjqrRqk4aAE5+afOgz0ia5mVVzq5WSONvW2akss3VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b="Xv3/odwd";
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE56B606A683
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 20:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE56B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=Xv3/odwd
DKIM2-Signature:  i=1; m=1; t=1798834674;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.net;
 s=s31663417:rsa-sha256:swhXdGSRtCNMifzTQ6p6ti3KFCKK
   9UahRpeuRYFnllDSrarKBEHzkwF+JrLipC54bVTwYuELqnDcMp1YKxDbyVM22iGnhfZViCJzCEM
   OTbx5Cw002TvN9WNU6ExyKW8YY33EOdx8chYfv1Z5pjI2iilVlQWiSqOML9k60TG13F/VxwyFpB
   h6Vq/19FnJpLsyozjE74/Tdc8uJ1prAf91VWBfdI0ISmfRws0Ub3g6uCwZXydTNKNMn1T5QSJ1i
   xQkKqZXzZGPD/Icedng4aQ3AcR0Z0FlOQncLOtnMDYB0jT4IBWX6FWuX4ZGCmcsu2B7KG9xwXmx
   Yl1hIFEfY7c9pw==;
Message-Instance:  m=1;
 h=sha256:
   fTiD/OPlgKDonJVI0LvyysYJLiRPcnTzTzlDZRqLSbY=:
   M8Q2jDMyr64tWSokOAq+IiHEgJB+/GhrLFeC8u2BYGI=,
  sha512:
   a9LfQMXVY2TJFDIifad64pW6fgs9CQ2p0ycjL4JVWABjOsm3w+JGs7DllleELPGIVbhqovmcSfsKTyUqd0LQOg==:
   cclqaP6tQoRT89gPoSmPzx2X1ydoz1x8sGTdiPkzCzrucWvFDVDKVcOERT/sxmtSnPNdvF4RUTsprtcDRQhwmg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1798834651; x=1799439451; i=wahrenst@gmx.net;
	bh=EnJ17eKDaTMaSfska/qwMPZ68oGfgG4fpY+R6vR5hqA=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Xv3/odwdmKYW3slaZYuwhQIXrzwIj8eVZa/QL+VIlw9q+z4TeStjATiYfPSy5KP6
	 G37rGadiSRf5cXfBmb14EDRkV8oNT56L3ng1c1tN7PumosyO0NbpZ5JSDUVgDiaAT
	 j9u1kxUn4mvIW4/TWcU2qAK5b+sMExUb+ObEGHa0fo04rJXlUxHglQfiOmESqcCt+
	 ufAPza04KRiq247zrE+xNWB4fYpogculXeun7F5PdNumGqFWzBBJBDux69IMd30aR
	 AAUM0dhte6FnyBV0WGcWu9fzH2FgXQQifNLWHeqTANC/gonsVGZVxdLo7lkbDa8Na
	 yeOJXPsVqkTEUhNNJA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MXXuH-1xny2m1Fkd-00W4lJ; Fri, 01
 Jan 2027 21:17:31 +0100
Message-ID: <4cb4f6e6-0ded-4e71-adce-08e05eec4ab1@gmx.net>
Date: Fri, 1 Jan 2027 21:17:30 +0100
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
Subject: Re: [PATCH] arm64: dts: broadcom: bcm2712-rpi-5: Add LEDs
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@debian.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Peter Robinson <pbrobinson@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Gregor Herburger <gregor.herburger@linutronix.de>,
 devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
References: <20270101182655.2855295-2-ukleinek@debian.org>
Content-Language: en-US
From: Stefan Wahren <wahrenst@gmx.net>
Autocrypt: addr=wahrenst@gmx.net; keydata=
 xjMEZ1dOJBYJKwYBBAHaRw8BAQdA7H2MMG3q8FV7kAPko5vOAeaa4UA1I0hMgga1j5iYTTvN
 IFN0ZWZhbiBXYWhyZW4gPHdhaHJlbnN0QGdteC5uZXQ+wo8EExYIADcWIQT3FXg+ApsOhPDN
 NNFuwvLLwiAwigUCZ1dOJAUJB4TOAAIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEG7C8svCIDCK
 JQ4BAP4Y9uuHAxbAhHSQf6UZ+hl5BDznsZVBJvH8cZe2dSZ6AQCNgoc1Lxw1tvPscuC1Jd1C
 TZomrGfQI47OiiJ3vGktBc44BGdXTiQSCisGAQQBl1UBBQEBB0B5M0B2E2XxySUQhU6emMYx
 f5QR/BrEK0hs3bLT6Hb9WgMBCAfCfgQYFggAJhYhBPcVeD4Cmw6E8M000W7C8svCIDCKBQJn
 V04kBQkHhM4AAhsMAAoJEG7C8svCIDCKJxoA/i+kqD5bphZEucrJHw77ujnOQbiKY2rLb0pE
 aHMQoiECAQDVbj827W1Yai/0XEABIr8Ci6a+/qZ8Vz6MZzL5GJosAA==
In-Reply-To: <20270101182655.2855295-2-ukleinek@debian.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Pom7lserOehXENrOpY3sQ5Khf40HdDUP1rBWGJ9ZabPmdUnoDgx
 P4vJkMHZ2Bk6d5ba1Wxq/87iwq61L+nmeu/EuuMyLQ2AnZ8MTwSxu4OmX1rqO49FoeDgiER
 da+i+MExVEN3R2gNXG9BmcxETtquKIAPy4b/2SWi7GNMMxSN0k/X1Pr6jSpCN2jsRj2BCc9
 c4eyElB/WqUNMqqmcsbEA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:sZj+cVUSGAM=;Xh3Y5RUFjeUBr2YQF7dUqJvZCh2
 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

Hi Uwe,

Am 01.01.27 um 19:26 schrieb Uwe Kleine-K=C3=B6nig:
> The rpi5 boards has two LEDs controlled by GPIO, labelled PWR and STAT
> respectively. Create a gpio-leds device for them.
>
> Signed-off-by: Uwe Kleine-K=C3=B6nig <ukleinek@debian.org>
> ---
> Hello,
>
> I'm a bit irritated because the vendor tree[1] claims that the GPIO for
> the STAT LED (called ACT there for legacy reasons) uses GPIO_ACTIVE_LOW,
> too. But I need GPIO_ACTIVE_HIGH to have it work as expected. The vendor
> dtb has some override that I might not understand completely?!
Could you please doublecheck it on GPIO level against the vendor tree?
Does the DT in /proc of the vendor tree still has GPIO_ACTIVE_LOW aka 1?
>
> Best regards
> Uwe
>
> [1] https://github.com/raspberrypi/linux/blob/664804e82bca22c2e318d8b626=
e5d2b235e73466/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts#L23
>   .../boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi   | 15 +++++++++++++++
>   1 file changed, 15 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/ar=
ch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> index d81498fd57db..6bd3da1a11b8 100644
> --- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> +++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> @@ -71,6 +71,21 @@ power: power {
>   		};
>   	};
>  =20
> +	leds {
> +		compatible =3D "gpio-leds";
> +
> +		led-pwr {
> +			label =3D "PWR";
The label property is deprecated, the common LED binding suggests the=20
usage of color & function.

Best regards
> +			gpios =3D  <&rp1_gpio 44 GPIO_ACTIVE_LOW>;
> +		};
> +
> +		led-stat {
> +			label =3D "STAT";
> +			gpios =3D <&gio_aon 9 GPIO_ACTIVE_HIGH>;
> +			linux,default-trigger =3D "mmc0";
> +		};
> +	};
> +
>   	sd_io_1v8_reg: sd-io-1v8-reg {
>   		compatible =3D "regulator-gpio";
>   		regulator-name =3D "vdd-sd-io";

