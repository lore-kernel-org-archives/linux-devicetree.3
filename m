Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721696;
	b=JAYDPsvE4AJrqngLMrpICYdxnBptdZPQhUARac9MuUj1h4E8oAtTcwiyNiFm10m5PqsV
	 MI2a2sZ8PiWj08OH3WO6Ykzxzq0U+gk4UqumE52MR1RH/ofXGBqXVaH39tQxGmzdxz8nY
	 3XNnZQni1RC/OghwK15QO3ewffTW24rRmHg/7AGxJMUJthvWCt+oOuPfuK8d6kzS2tkUk
	 UG/HDkjbjIGkxF3aBG/njz/WqYK9uBv1R4y3a8KgPZUgMg78UXI6ls/8HHrBRFknQIZds
	 we8RXGzMktcHP3dEDjZgaUKoUwOVzjReailtSLucWiHTzQA/epywhxO+PYWUbHCwqng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=H+N9Dty+4MBgotgIUYrJn13Oi4td+B4TN3UNcfH3mKE=;
	b=w01320sCxbHUrC+yxCTBqLRPTrPTsXcUuNfMnnXDdvFHMsfoKY2+cargMtCVyB4VKt/m
	 KDSwfVttAQ5p4eH96xXLHd3949M1zIb+hZEfrm0XeI8bcJ/xevrCFxU+8oWyQtp29eToH
	 /a5bXaZS0Evhj9rnsPTsOl6hVRfBRNpyWQ0KG19l9Fmka7NExggvGcGjZt6iSjt1G0Eu+
	 mS7QmsIdtzvxWpI0GsfTOwKkp7GRXLoA1Dax7+ZywqtedMVpoYqjXxZwiVEG7+1uDVdLm
	 eAJmL1hG5AGiTD33ZzSCBfAPqM1yxfq+ltvhlvHLRsyjFd6WPT1J9wEg67n/L+QT+Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k+XIiM9G;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E7D3606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 09:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E7D3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k+XIiM9G
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so346188f8f.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 01:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721694; x=1797326494; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H+N9Dty+4MBgotgIUYrJn13Oi4td+B4TN3UNcfH3mKE=;
        b=k+XIiM9G3ZTfzKYpjgSHYSc5hWmNETatl5D/EiCWdvCguFDPfJLkzgBiDu+sjKjpzn
         vxP9Hah5tQOLHWae4UZb9w1UpeZEQ697UB8dV/mr1fDutmDQJL5zJvDMd/2T4B6l2oY4
         pveAiqxv/tHsOqroRT5SHVQ05JECNdyx1Sugjba0Slw4Sr+DEJgdVkcFjAOmjLZU1+8p
         dPxcOd7RqX1MpW1selVP2tqmmwTxcdL8PuOAo6897pcMxB8uhYaZpwiRfou8mZ0O+bG8
         cheJzAZu3tonBUe0/Xc0wIK1qIt92pF9rxTmfCQAmywfDYc48Y5F6vgKsxo41xHZMGzK
         rzxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721694; x=1797326494;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=H+N9Dty+4MBgotgIUYrJn13Oi4td+B4TN3UNcfH3mKE=;
        b=foy7t0Qoxb60SsuQJb9WLWKRe95jlWiS1biLr5aQ9D/o5cWjkC90HStQ6dmH3WpwDf
         63MfdkD7n/yDA6sz3tVzx/XuZn6k9eOKbqHCr/Tn38XfrJGF7+7aBsvFAXL2USCJRkL8
         1S88r4EJMPNlSkEFzKYLx88Rwvav728bSXGXIhkIfYUbaJmvGNtf2ZG3dPWmcL8skxvs
         V+nTs5FOaeuKas9oD4kqA/fmftka3NcqbTl24cla1t6lERrhrYgf/XSRbvWFM6TG3mio
         SnqpoCynfTsamVAE8kmqgernwaWi90veIzpsE2O8O8R+OvkNKiGCHUWfKnrvGp65ISDg
         EMGg==
X-Forwarded-Encrypted: i=1; AL+hErHcZtHmYb5eGCN78rJ9wX54FAvOkJww5bGJR1JHmDS6JukLm3rpWsA6RCb+TDG3QitMWcEHHPAp0N/W@vger.kernel.org
X-Gm-Message-State: AB4q+uGJlbSw5OKhLb6dSSVHHBAwOgC3tTBwhlYurHGU5RJQKZfTz767
	FKDLbI6w5EtAj7e605o8j062sgnaV2kyTQOK8WHir5vUUs4xQJ9+8zE8
X-Gm-Gg: AZFdTZd5+FzwlTomT8g4VKziLD0wCIdcNTepJR5dxdi+DQ30H3uFTpBEreztwcNezGP
	v73Ip/qTvS7K6CaRmfORPDe6cKmtkR9eIytHNIChZGFp//I5+JyfPoHc7bxn/0gp3dzVbogoDKw
	c/U4JCJYXIoJtx83yBhZIh7FwLt2t7h+oXxYzg9oe9pHYQEEvDeeG6jyhgJUghFbyWF9QfG6Red
	pswQAmHfUIeL8z8n7uPUQ7DDSInVBiMrYcMI8lETbR91iL4WjJ26NpgMpFFTUdXZ4KNhGGCO0cb
	7LsAskq9gKLAWpicySduoVUBEJ541A4kCojyY17exey1KIELD0D7HAZabv/Y2c3Nh2WnQMBVKa4
	5FF0VndRFUW98DLTObh/9ixQidg6CiLnJlmMQu8GjW8MnFCuRjPC53eUbSPuIpkJMPNYrjprVpC
	4eTzJk5pjadsqdVq37h3a0xinUtB7EpZRPxoe8L6Gk3/EFvF5/Oi4fY1vSG4AJkmlwXjlrdrVEa
	PiFdBA08GzU89ZPEfvwAbUPLIRDZkuQq+vd9r8YzGUv19VrcqWuKaIOuXaDWWYmGN9evmDj5uFs
	0sJjHTJiAy+zF2SC7Q==
X-Received: by 2002:adf:e011:0:10b0:490:39ba:4359 with SMTP id ffacd0b85a97d-4d1e909a82fmr18527853f8f.23.1796721694328;
        Tue, 08 Dec 2026 01:21:34 -0800 (PST)
Received: from owl5 ([192.44.12.31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17340187dsm29935761f8f.27.2026.12.08.01.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:21:33 -0800 (PST)
Date: Tue, 8 Dec 2026 10:21:31 +0100
From: Gary Bisson <bisson.gary@gmail.com>
To: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.li@oss.nxp.com>, Eric Nelson <eric@nelint.com>,
	Frank.Li@nxp.com, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] ARM: dts: imx6qdl-sabrelite: Remove undocumented
 'gp-gpios'
Message-ID: <axfMG-xfzK9O_ePQ@owl5>
References: <20261207193010.158276-1-festevam@gmail.com>
 <axcRKv8CICV28Zgz@SMW015318>
 <CAOMZO5Bk1+kgr3Kfn=oeJMHC=QqLYRqvL9vq0yX0LLMd+zSBxg@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAOMZO5Bk1+kgr3Kfn=oeJMHC=QqLYRqvL9vq0yX0LLMd+zSBxg@mail.gmail.com>

Hi Frank & Fabio,

On Mon, Dec 07, 2026 at 05:35:26PM -0300, Fabio Estevam wrote:
> Hi Frank,
> 
> On Mon, Dec 7, 2026 at 5:04 PM Frank Li <Frank.li@oss.nxp.com> wrote:
> >
> > On Mon, Dec 07, 2026 at 04:30:10PM -0300, Fabio Estevam wrote:
> > > The 'gp-gpios' property is not document in ovti,ov5642.yaml.
> > >
> > > Remove it to avoid the following dt-schema warning:
> > >
> > > 'gp-gpios' does not match any of the regexes: '^pinctrl-[0-9]+$'
> > >
> > > Signed-off-by: Fabio Estevam <festevam@gmail.com>
> > > ---
> > >  arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi | 1 -
> > >  1 file changed, 1 deletion(-)
> > >
> > > diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> > > index 308db8af7371..a94428e3c25f 100644
> > > --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> > > +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> > > @@ -366,7 +366,6 @@ ov5642: camera@42 {
> > >               reg = <0x42>;
> > >               reset-gpios = <&gpio1 8 GPIO_ACTIVE_LOW>;
> > >               powerdown-gpios = <&gpio1 6 GPIO_ACTIVE_HIGH>;
> > > -             gp-gpios = <&gpio1 16 GPIO_ACTIVE_HIGH>;
> >
> > Actaully, I want to remove it long time ago. But I am not sure that
> > gpio1 16 control what. GPIO1_16 connect to PIN33 of J5. But I have not
> > found camera module's schemetic.

The camera module was a KLT JAL-OV5642 V2.0 module, with a daugher board
adapting from J5 to the KLT connector. That J5-33 is actually going to
pin1 of the module.

According to the module pinout, this is the strobe signal, which is why
it can be removed as neither the driver nor the firmware support it.

> > according to datasheet of ov5642
> >
> > F9 GPIO0 I/O GPIO port 0 / AFC port 0
> > F10 GPIO1 I/O GPIO port 1 / AFC port 1
> >
> > Most likely connect to F9.
> >
> > So I think it'd better fix binding to allow control F9/F10, even through
> > driver have not used yet.
> 
> I'm adding Eric and Gary in case they could help clarify how GPIO1_16
> is connected to the OV5642.

Acked-by: Gary Bisson <bisson.gary@gmail.com>

Regards,
Gary
