Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495805;
	b=vQv3CDePT14kKivpxZQjjd+0ZiEZwYrI2ZREh2GBluWjYBr1FzyueYU4DkfZI1zLQKYt
	 pe7U7qDDXQ4nYZKQ7xIK11BwLyX1Gv3LCCZ6sKJPT5mUcL1nLPMvubVpvLX3jjuPBZwsB
	 oCdK+qf+KCNdA6xAn2iScwXdfsqzsB/MHKNsYPPx9VTeLZFdHi1/eNmHjonQwGtm4UL15
	 1S8eYdZ0widF20BB6o0iI2qZAmLTkceswv0qtwicv9RQ1eikukzeEznLT7+p0+TFpvwd+
	 uSMU4kxWZcrS1afUx5yWQPiuv+cqeYyGYsE6TW0keS5uh58bGgb2to0vlHugt4tOAlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495805;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PXfwPDMlWIgN3dhKH+YsnNi2S8k2aHJfrDSrfkAxgSk=;
	b=xWao3p26iJidLNTs7qYuWcKLVy22tjciCfKyOwsr/d4/kajeoQ9gWe+dWF3XdSWYv4Eo
	 cZCv1zLSVNgv0CmIQKUOKFxCYRDxBHZGsGzxSbSbpYrYA44x56cbGqX8oDR3d9avWGYYF
	 d/Ew/M06phkUkCvEYH39hCpPM/C2JUuBtq6wW3cIxVymeuKKr/Nl4C8Rbpt/eOH6MDHBP
	 SPJcqhDF89r97xMl499gv2+ZZDOyBjV8JovS2i8UHerxUesa0FVzAFKz8WLX8IqKDUxT6
	 yK5GIhScM26K0V9aTm2bFOol0Rk+WTZb7pADptRcwymlPIEEa2etOIUK7JWqwLKZrVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aORS17LW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TbDG/eZi";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8FF606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E8FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aORS17LW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TbDG/eZi
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bwV32395354
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:23:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PXfwPDMlWIgN3dhKH+YsnNi2
	S8k2aHJfrDSrfkAxgSk=; b=aORS17LWG4VoLmuIwuNUI3DDFwGjERVn8AwRR10V
	z/vUs+vhpfvPMcc8QlitgTbf4dOdcCtRljNB590z4HlPszTX6Q/63/pQHUrSemAI
	k4vQVQ0dF9VQc1ymPvVgn3AK0cHwUjnvJvrfWikoje5i8HANjxr8Joqy8sQYJDFo
	3kp2v82Xjiz2oPo9IcRrXB/BIEj9mjtXbY5XyF2vXvxu/5HiDorHMBU+73UzQTJh
	s2VBV1HPH3COXF8AJfbyGSV11OVLiTUms4Kq70cJTRjxs6upXD5Rr7zFtDKoxFV5
	TbW9pORZCAAMtCD+Xa1vn4uQdJOUcgfATD2lw8m0tUrD6A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkasy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:23:23 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a37bdbae0so114172485a.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797495803; x=1798100603; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PXfwPDMlWIgN3dhKH+YsnNi2S8k2aHJfrDSrfkAxgSk=;
        b=TbDG/eZi8m3TK/gO5kHzMG0ziRLXARnkTjA2ApCGpcof4pVb+wKVT2EBaj9m+1HtFy
         jghvciEwRYfBOQknjatN3C9ci/xJemcE4LwkwJS8alsSUYttpP4NpSUyYE97VDe6vagR
         xVf+Dup7ZnWxryCvM9GasJs+EVWLMnBWAo/Zym3ZdLnowww14FYAd3i/FvYB1nT9zt8r
         JRLfD5mQfm20ijMzYGJyzKFBReXq2Wt5hr/5AbI7H4ILTvDAxJLRJUvBuZcNP0g65+Oo
         0d42yG2xBVyKAI6bEk01LqV0pk7cBGMPNTa01UHUJPFZ4DnoHpXIqwRjIlJoJmnc3C+g
         TKxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495803; x=1798100603;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PXfwPDMlWIgN3dhKH+YsnNi2S8k2aHJfrDSrfkAxgSk=;
        b=x/S+E/+PQaY0bxK+LOhUqqGi7CK9No9taselDvhNKFqm0UJiiEUxIa2XW+85DZq6VT
         3WWTlf74AtURUIgmtUG+6++de4/XBir7QtZLY7rW9sgbSRP5ZtRor2oKAxD9SJJNhNVB
         uwGu4u67ISXXfi/w8wUedmM7XoFzylrHTHhCuSRj+cnjiRWUJ9XL0D1NKS8wF4ykIP2a
         RgVzwzhNQmSqHXTZxaUFwtaD0mYLsPEuiUdpL/OqQhZJM0SSz6yEcxq+LSdNpjVbSMYF
         8dJiDZYQG1xVzWnXZGo/OoSVduvzPBW8gfFOG25qGevfoxRnEjFi7L4jcqWAeBQb5bk4
         q1wA==
X-Forwarded-Encrypted: i=1; AL+hErH74ir7R2T937rVijMD7mgIFSMdR8pXhIPsD+p4e8qdUMJVphiUqOA5krnZHmY8vrz8RSY9eh+a1gAm@vger.kernel.org
X-Gm-Message-State: AB4q+uHsvtW7YcoWvxR1KwTh2UeCKDqCGuf75bOZwoaJVocSyfezmKPe
	UpPnOUtiPRvqfFLLaFa0MHShPN0I2L2CfKelZ8JxBMMmeXuIOzPDj3ZVjNka4zssSiTfYJ23Ef3
	YkaG0eD5CKxo0FgMQIk6E1XEcDS7KQhm8At+98COy0LqwKhLTWfy2/h3/AybK7RdP
X-Gm-Gg: AZFdTZcND/STNotgpAoXsaJRJiiLYf9nSigXnZtihgTeJjs2KrsnwN0GuHffk2GGZ0D
	UFSbWeov2UYNlPh9gKgbBBolg+JTJ8Y1T23XjbOhMvTAp/nOr05yB+ztjNeLgsnhq64APX/cUdw
	DSwKJGa3/f4vtxlcYs9nbd0Se82s+KfVPemlc8OLf95jQfk7GzOnb4iSdsHNjVYCgoK0awlQf3v
	7555e/6ag7RyePTrabU/w9DsBtR+dnIbJgLWa0rQZiQsK6YtJiZ1hUUNLX5xBcbdEZv4slGS2hz
	6QHghRI+9iLy+HgdLV5uNUz4QQdsArjeVitBDOJqQChuRpsJwTxBq7rKkmy+scaf/ii1CYwEIzR
	m8TakE9SpFNLAu+eM91XUnZ2QcW29w7tRe7vr/B4JXUm2+zZcsrrs5UGQ6uxqODTeuZLtKLli5X
	4=
X-Received: by 2002:a05:620a:c4b:b0:942:a42a:78a2 with SMTP id af79cd13be357-94f121edba7mr159333685a.31.1797495802377;
        Thu, 17 Dec 2026 00:23:22 -0800 (PST)
X-Received: by 2002:a05:620a:c4b:b0:942:a42a:78a2 with SMTP id af79cd13be357-94f121edba7mr159329585a.31.1797495801766;
        Thu, 17 Dec 2026 00:23:21 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e5fsm11652620f8f.38.2026.12.17.00.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:23:20 -0800 (PST)
Date: Thu, 17 Dec 2026 09:23:19 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Alex Elder <elder@riscstar.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, hkallweit1@gmail.com,
        linux@armlinux.org.uk, Daniel Thompson <daniel@riscstar.com>,
        ansuelsmth@gmail.com, donggeunyoo.kernel@gmail.com,
        mohd.anwar@oss.qualcomm.com, devicetree@vger.kernel.org,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH net-next v3 1/2] dt-bindings: net: qca,qca808x: Add
 regulator properties
Message-ID: <ayOb9842BFjd3eIx@lore-desk>
References: <20261217001248.2558159-1-elder@riscstar.com>
 <20261217001248.2558159-2-elder@riscstar.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="VVQxqOeFT3p/nTbH"
Content-Disposition: inline
In-Reply-To: <20261217001248.2558159-2-elder@riscstar.com>
X-Proofpoint-GUID: 8-7I25u5bnQUehwK0KzQdqSCvCxVrEWQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX5d+NtnzcfveQ
 9JBOQG/wfXhxeQb9tMfYA0PtE1wJuixTbFcADCYtAmP8mGJAcIoc5fkk9FcJuC2oLiwQ09i048M
 SGxrYvPAv+ggYj8fnZhxXw5HED9ZgIA=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b239bfb cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=ee_2aqc6AAAA:8
 a=EUspDBNiAAAA:8 a=dDdhFc70yUFm-WreQmQA:9 a=CjuIK1q_8ugA:10
 a=7MT71KSCGyBFVDzxNAkA:9 a=IoWCM6iH3mJn3m4BftBB:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX37m/+J3gE9fG
 50aDmk5nV01l7Cagxd8s/BhHOg+dPsfpjVxRKyWu8KeDduBAZ8qMdbHlOHlK7lTY7WLlCKJroX6
 orq1NiIwlZeuPKyHl324C6lnEIhTYTsVxflnltqU+KKT1IOozBTZ1Vw1/V5SWi4dnvlbqnm+wS7
 rFTX2WrUTr8SFecic0zI5XiLNvS5P1obSX0bpG8PXUAQuNbC36tR1dmIm1yPTUL2t1icD7Se/jw
 Rs++CeipOu5wPbfwkK797EGPvWOeSOrlEBWV2trp++28+mGotVakg2kKT9lnseu7px5dzaxICDP
 WFVdDpfFv/kQnGip8PsQxxeqQg2pTNFTfzTsZnVChe/X+DHS71dw+HKoo5I+4nS6LZ1iydeSJSk
 QFQm2FQp+mwR0w3x/rfUTPxx6KR+UsrsKD3Sg9tnhR+bW2xNlzNgIz+PREuOubrZ/x1xM+VPmfS
 5gbZSNHLAxvQeKjnNpQ==
X-Proofpoint-ORIG-GUID: 8-7I25u5bnQUehwK0KzQdqSCvCxVrEWQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170033

--VVQxqOeFT3p/nTbH
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> From: Daniel Thompson <daniel@riscstar.com>
>=20
> QCA808x has four different power rails (although in many board designs
> the different rails share a regulator). Add each of these to the
> corresponding DT binding as optional supplies.
>=20
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Co-developed-by: Alex Elder <elder@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
> v3: - Added Krzysztof's Acked-by tag
>=20
>  .../devicetree/bindings/net/qca,qca808x.yaml     | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/net/qca,qca808x.yaml b/Doc=
umentation/devicetree/bindings/net/qca,qca808x.yaml
> index e2552655902a3..03daef1c7a4e6 100644
> --- a/Documentation/devicetree/bindings/net/qca,qca808x.yaml
> +++ b/Documentation/devicetree/bindings/net/qca,qca808x.yaml
> @@ -17,6 +17,8 @@ description:
> =20
>    By default this special PIN is set to LED function.
> =20
> +  Additionally, up to four power supplies may be separately specified.
> +
>  allOf:
>    - $ref: ethernet-phy.yaml#
> =20
> @@ -25,6 +27,18 @@ properties:
>      enum:
>        - ethernet-phy-id004d.d101
> =20
> +  avdd18-supply:
> +    description: 1.8v analog power supply.
> +
> +  vdd-supply:
> +    description: 1.05v power supply.
> +
> +  vdd18-supply:
> +    description: 1.8v power supply.
> +
> +  vdd125-supply:
> +    description: (1.25v to 1.98v) LDO regulator power supply.
> +
>  unevaluatedProperties: false
> =20
>  examples:
> @@ -39,6 +53,8 @@ examples:
>              compatible =3D "ethernet-phy-id004d.d101";
>              reg =3D <0>;
> =20
> +            vdd18-supply =3D <&phy_vreg_1v8>;
> +
>              leds {
>                  #address-cells =3D <1>;
>                  #size-cells =3D <0>;
> --=20
> 2.53.0
>=20

--VVQxqOeFT3p/nTbH
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayOb9wAKCRA6cBh0uS2t
rOYHAQCASpGvQ3crK+bKWFNtZXpby9Ve1W0iupXJ1Wy2SoGkWQEA2WKKP/fEA/w8
kHqqtH0pIklMhTNXgA8V1CqX8zA9eQ0=
=9xaB
-----END PGP SIGNATURE-----

--VVQxqOeFT3p/nTbH--
