Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796926265;
	b=tW/EHG/xk2jfElta+179RgEUDpCkInypCVLxzCfLpUHyO2PbKXKK3g/blsXFMaimQVmv
	 c01sX4qtSOsNvY484mwwf5aUHXABb1rNbHlBJ/b+EVdP1rXB1RykxkiDOecF2Ebp8mIAH
	 TdMqTBrNJuK8XDOKhX05Dh6QnnmxQD/4rSyVXSHEunTlKrRIRCztA9Lwhygbyi6IZz/AS
	 CswxjNVes6cf73/fwS8hRdUJtmMoAOY0F8+fOlDYGChzYPA6CO5jpGNnd5PtLPPYW3QEP
	 8hQ8XX4bxN/FXa0UOdd5dU+F9rFKZWbPf7+VkDn/N5K+XWmKoi84tIIP/kkq+0JhdAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926265;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=kryhTstT7d8Hu8RSRGJ9j0FXKUt38jMlXFQwrevh5No=;
	b=Hvoz1/ePn5vPaA9LE9XjKxdRrZXSTtPzvI/H5cW/ztVOVocbSWP8sMT6UsViMqbCsZly
	 p637Y1jLbhNERojadbBNpc8GhaCGQUS3kg8H1+LH2wEA2DbC4zNiHOx7HtKXbPxsRijJu
	 VhuDWrL6Z2c7Fzx5FNktSxHacT1JYgcArSR/mgfvL24FZNHZ2ceaCVS+PDQfHsv3L5i25
	 jbP0cpQFaDz39npS1zXRk4WLcyhgfWphT2sRIyhoFMRHv95W3rHZjjeCU7qSqTT6rhM60
	 M23W793CvJ8m/uhiSv0FgkKomvFGIe6ijoto7l1PRuyU0CryamEWDLhcIqy7cy09XnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dsujova0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ADsuDURr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB505606A68F
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 18:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB505606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dsujova0;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ADsuDURr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796926263;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kryhTstT7d8Hu8RSRGJ9j0FXKUt38jMlXFQwrevh5No=;
	b=dsujova08ugbumeHhg89GRC6ZKULbziXmAu9MdhQl4RxncfLFolJVz1Juq5ivaDvbNUsFO
	z92IF2tkgDcJ+uECfnyRtsgUZMEXTWwxCxx3wPXMEtVlSCqOXzn6Gtbf0xcE4hfQm9Iap7
	qp2sMc7QhtnQh7HuH0Z7nwTBcGsf564=
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com
 [209.85.167.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-107-L4Bn5VGHOXeamqf87rCONg-1; Thu, 10 Dec 2026 18:10:59 +0000
X-MC-Unique: L4Bn5VGHOXeamqf87rCONg-1
X-Mimecast-MFC-AGG-ID: L4Bn5VGHOXeamqf87rCONg_1796926258
Received: by mail-lf1-f71.google.com with SMTP id 2adb3069b0e04-5be496d4677so216720e87.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:10:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796926258; cv=none;
        d=google.com; s=arc-20260327;
        b=fgiPlPhb8lnNalIImKZEqfXHPagk0zkQFbEy6kITTOyDWhdJ/gL5RF1BgucqKOaZlO
         axkjiP0M8GRC2LYcIp1Cu2gR4mAZ0TnBcTEmZ/yNFzAAOEqveO5YcJuuUXiff73yBBb4
         p/jVu90nwpGGMhMaiWmLDskRdL57IULmDIbB18U9a1F3wGqXfTP8saOcLEEQCylCXi5G
         /0WnzXUDGn7ih9/zQHpTQjnztJNtXZl5ueART+7FW/t2QebS3c7kuytk9mH9d0Y2uYBK
         BDJK3ucsfeIW570yKYWjoVBMymmWbD19DUejUwPLCNzDz4KvC/V7UxqYXUyGljWazZzk
         ye0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kryhTstT7d8Hu8RSRGJ9j0FXKUt38jMlXFQwrevh5No=;
        fh=2NAQwM/komv9KoEl1yL9x3WTOR0x3k2JOh0uJLZ+wFk=;
        b=JfZZcjZED30u0N/l1sYM8i9PtocB1P4sOJevFx5wHq3cCzl+3DDmazncoOYF+3Dufn
         D8dHtUzD5Fdbr1eMoAYtBaVc/JIqIlV/SZpE/bhglQ77Y0mIokQ3xwKxPMsFOy8y2AED
         CoHW1+cNLF5gJ8gk+JyVJAEYeYI8j3xSbP88ZCxVlv3JibovAHk/WIMEgwgwNNYAzVLE
         gF2PIX2SCQNkz+Fukd7SJpAVo/QwznMddG0uSAK1CVi0Lf3gFKNM7on4jyfbcGMHWODp
         rawzOlYn26TJ8CIUlltxAgReqryMAzCoHam1lkh67AxXEtiG4qWvA3R1DoAWgB02R3ev
         3iqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796926258; x=1797531058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kryhTstT7d8Hu8RSRGJ9j0FXKUt38jMlXFQwrevh5No=;
        b=ADsuDURrwg2DtJ9LKVCKq2QesxhgcI+RW1/aVzhIMe0YNaxUXcPV2m8X/ZzrWH2XNF
         n9QBCJWRlRifRZMNZQd9qdB/odR2MWK/ptrxFgoNsLZoPasvnV/XQOgeA4edYsOkIiwH
         nrwAKsgTQxwzPqeIKMgHNugfE24JUoxk0T3bpewg86RnNKIICyw/qV25+FOKpQmsY2Xb
         IX1ceeudS+ZrgKiehOUKNLP4SHiAxJvDol/SqYU7/Y33+o5TRRtgbGOvrNnuDtg9c0qo
         1A2T13qNIpVf+J4g1DZPxaOyiL5GJuufMX4CB66sglziJga5HNCg4sNsyN80rinjK5+F
         XrNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926258; x=1797531058;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kryhTstT7d8Hu8RSRGJ9j0FXKUt38jMlXFQwrevh5No=;
        b=oOI48mZkcDAc0ahNvv3WqsVhqLYVTfAlX78VWRJ/8kl/eHd58Cs8mkKJM3W8vjiz4t
         2CGdA0+Ds90iAobifL7AWShsKag6CGIe5XJfEyRUOCOsOovPejGpLpCEz2U5nBy68muW
         A+26GNbjjZsblQKArzcT5AaiSh1T8JjEQ0NfcWpBvBsL9eqLx5MKYs5Jj9K4zoS5JwoG
         5uEPhyNblFpbUVRotU1T5we3yhsni/hsbA+SF3ul5/IRmKdmzxM8GvtBOVoQfEsvtPs8
         KY5zC9N1mG+sROnuRo/+ahiClRM9EskL3Yxixfq6ob/36/mWWWYKp9C1uTJJcbc7z5X6
         NhqQ==
X-Forwarded-Encrypted: i=1; AL+hErHW6yY5ZM5TGIbrBS8RrV71/1vjr98c/ddaKJnZl1TcNAmIwGIKcbUx8xTm7LInzA+c+AqTmNiKS5Gf@vger.kernel.org
X-Gm-Message-State: AB4q+uGnm9aCnG6bdBACMUdM3AAYje82rboz5rOYb/I6jnUnNgDgEO+m
	I7mY+o6Zd47CoQt44crV/kP6FYCU4g/1ooQikcUAY02bI/PnB/EWT07SulVwzJBgPMqVYxMZkfR
	c+marJGSOSqDwbuffitTNP4A4iiQMVIh+FIbCnAYSyUI8zy5YZU8rYtPcjd8cw80icn16qC85H7
	ukrOLXMa2GuWECixlAqt+x9c6Ibq4Q/ycv1CHCB5A1l6OyAu0swkY=
X-Gm-Gg: AZFdTZfCyTyeYUWDvN4/JDda6fgFaml3ISS+8dkdS4VE9/BUlCGxkCqkhCjZQ7+HlBI
	0RH+nGxC2DFHcKJRxuhFah4t+XQMTD5RDrvYgfAAV6ZTZmFU2CAUTw91oYsn4lvDQ4Cen3X1R/h
	Qyhj6DF/lxqV0tpogdg6TAmuEurGojJ5ji1jzVbKw+trGB3nskj+QA/YNt
X-Received: by 2002:a05:651c:a10c:10b0:3b0:19ed:2bfd with SMTP id 38308e7fff4ca-3b2ab573a4fmr23701fa.1.1796926258304;
        Thu, 10 Dec 2026 10:10:58 -0800 (PST)
X-Received: by 2002:a05:651c:a10c:10b0:3b0:19ed:2bfd with SMTP id
 38308e7fff4ca-3b2ab573a4fmr23681fa.1.1796926257830; Thu, 10 Dec 2026 10:10:57
 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com> <20261210-b4-s32n79-mru-msi-v2-5-1a6a67d990c8@oss.nxp.com>
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-5-1a6a67d990c8@oss.nxp.com>
From: Enric Balletbo i Serra <eballetb@redhat.com>
Date: Thu, 10 Dec 2026 19:10:45 +0100
X-Gm-Features: Aa3M54rj-gk4TWS3OvNoN6YEQnxaw3gEzAnxem0k6zi3pNAhMT_u9F6bO1bRf8Q
Message-ID: <CALE0LRsrC3Zupr6TLJ_7cxVz6DPxJefPTXO9ehjWdpgVqwONwg@mail.gmail.com>
Subject: Re: [PATCH v2 5/7] arm64: dts: s32n79: add the MRU MSI controller
To: ghennadi.procopciuc@oss.nxp.com
Cc: Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, echanude@redhat.com, aruizrui@redhat.com, 
	Radu Rendec <radu@rendec.net>, clizzi@redhat.com, NXP S32 Linux Team <s32@nxp.com>, 
	linux-kernel@vger.kernel.org, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ghennadi,

Thank you for your patches.

On Thu, Dec 10, 2026 at 12:57=E2=80=AFPM Ghennadi Procopciuc via B4 Relay
<devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org> wrote:
>
> From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
>
> Add the MRU MSI controller node with eight MRU instances as its children,
> four from APS0 and four from APS2, each with its register space, SPI and
> register interface clock. The other MRU instances are not part of the
> node.
>
> The node sits in a new bus@40a00000 that covers the APS MRU address
> range. The controller node and its children are disabled by default.
>
> Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

I tested this on S32N79-RDB with all the series applied. Those nodes
are enabled in a follow up patch and  I locally enabled the NETC IEP18
node
(status =3D "okay") to exercise the MRU MSI path end-to-end =E2=80=94 ENETC
interfaces come up and network traffic flows with interrupts delivered
through the MRU MSI domain.

Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>


> ---
>  arch/arm64/boot/dts/freescale/s32n79.dtsi | 97 +++++++++++++++++++++++++=
++++++
>  1 file changed, 97 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/freescale/s32n79.dtsi b/arch/arm64/boot/=
dts/freescale/s32n79.dtsi
> index 65cf65e82832..7d36c19d1f0e 100644
> --- a/arch/arm64/boot/dts/freescale/s32n79.dtsi
> +++ b/arch/arm64/boot/dts/freescale/s32n79.dtsi
> @@ -12,6 +12,103 @@ / {
>         #address-cells =3D <2>;
>         #size-cells =3D <2>;
>
> +       bus@40a00000 {
> +               compatible =3D "simple-bus";
> +               ranges =3D <0x40a00000 0x0 0x40a00000 0x2000000>;
> +               #address-cells =3D <1>;
> +               #size-cells =3D <1>;
> +
> +               mru_msi: msi-controller@40a40000 {
> +                       compatible =3D "nxp,s32n79-mru-msi";
> +                       ranges =3D <0x0 0x40a40000 0x1100000>;
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <1>;
> +                       msi-controller;
> +                       #msi-cells =3D <0>;
> +                       status =3D "disabled";
> +
> +                       /* APS0 mru1 */
> +                       mailbox@0 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x0 0x40000>;
> +                               interrupts =3D <GIC_SPI 705 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x10a>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS0 mru2 */
> +                       mailbox@40000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x40000 0x40000>;
> +                               interrupts =3D <GIC_SPI 706 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x10a>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS0 mru3 */
> +                       mailbox@80000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x80000 0x40000>;
> +                               interrupts =3D <GIC_SPI 707 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x10a>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS0 mru4 */
> +                       mailbox@c0000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0xc0000 0x40000>;
> +                               interrupts =3D <GIC_SPI 708 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x10a>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS2 mru1 */
> +                       mailbox@1000000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x1000000 0x40000>;
> +                               interrupts =3D <GIC_SPI 735 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x12e>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS2 mru2 */
> +                       mailbox@1040000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x1040000 0x40000>;
> +                               interrupts =3D <GIC_SPI 736 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x12e>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS2 mru3 */
> +                       mailbox@1080000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x1080000 0x40000>;
> +                               interrupts =3D <GIC_SPI 737 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x12e>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS2 mru4 */
> +                       mailbox@10c0000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x10c0000 0x40000>;
> +                               interrupts =3D <GIC_SPI 738 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x12e>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +               };
> +       };
> +
>         cis-bus {
>                 compatible =3D "simple-bus";
>                 ranges =3D <0x4f200000 0x0 0x4f200000 0xc00000>;
>
> --
> 2.43.0
>
>
