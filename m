Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241575;
	b=jFPLkXx7aDOsXWd1v7gTvriVj0MpnyA0pGH5dnbDNlNVR3grLQAXlfTs1PQgryhsWK/v
	 T5pmATZjH9Botk567EJk9ihm+FqDcnoIFgTHeBL+b+R+tV/zTtpsqN/dC629iyhzNXsry
	 6QG3zUWkz7x8yyDqpnzbV1qx+M8iQpnb7xKXCekpwhE1dq/KsBeE3NstgzMAHYg9kI5zC
	 9w7jOhYZpQrzBUbDzLabwGwksOGNWbeJPN42+IJ5+eclAjizfcGngQER+KFPWSOheDR5/
	 dPuPHkeEi0T5wkjYzo4qOpfnNqC/erUl9+IDHPf3SEmr6L1JHOLKtJhUHBKqacmDbwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=v/sfGyKwVN6s9PQuwp3Ec6GNLzmNFQkLENbU89h37PU=;
	b=OpPCUUQZ06K5LF/mRkAkjcLID37LknzMcDM9XnlFyzozYPeTbEgM/gOBZQQS6fxJzIXm
	 d7pSNmUn6UpfGt6NgQeHo2dZYuJBbucPMVJYCqVSd3u52fpXnZLPhFiR9OoPlnlwvMMNG
	 PCX/BiO18KuWb2mGGUcorMiT+Qc22qPz9iLUAs5twLDoytZbot7jQHzdCWQ8YLFre4wzh
	 56zb0teRGYtXx1FriPH7A+LFyk32V6kOFtXmqCli7YGaK0mBybzdHyLAe+nPp64slrKnX
	 J36I+sD25hwvPbxIcnjq15MDLsFtUcTlFsp2MbpRgog6JbHITXQ6GME5zhmo9AcCGXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q8W2D+NC;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F94A606A331
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F94A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q8W2D+NC
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so3588265e9.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 01:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797241573; x=1797846373; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v/sfGyKwVN6s9PQuwp3Ec6GNLzmNFQkLENbU89h37PU=;
        b=q8W2D+NCAsEovyAdjJoScTkKwkRtilCUoLtWQIbrXtuTPIDHqxQ9CN9k2J40rd7Aev
         rjvJStN4zEzfyMzgP1F35uIVm0SAvgqYZakohDNRf3E8poFA6j+edcIK/tkUw3PGOfPP
         TeLg7k6tOiiGk1b6Chmu4smCQ9ZAZN0UF3/3nnzco8/GWWykOIIoIhFT+X7YOizjjbRO
         h8nYtV04NFsR1d879Qh6OBQZFQRRD8NzccX4SqMMPCgV3J2DF1MikRXPTyBN83hi78OZ
         2TOj1oz4JjF24wKEork6OkstBNPP1SLDrzEs/pX14log4PN7P/D83HZSJAk9vYICCWDJ
         nI8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241573; x=1797846373;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v/sfGyKwVN6s9PQuwp3Ec6GNLzmNFQkLENbU89h37PU=;
        b=KjLp3h2HamgOWG+E+pfPwp/B2WHSw2HKsCUFA4z8FAjks8ORpupbMx5Mt5StCZ4rHt
         cAeTQfRJmnpMhF42w9sFd68j+mLvaCWxMBjTW6gBDB8u7yPp20wL8uIUYSwWJA/pmhYm
         2Y/y0uYBDg/Qt5NGXdXrNOrPoeN80DsV5iDp7oirGLsSMhhwQREZD9FD4HX+sMC4S8Hc
         OaDr9DqKK2G16tV4ZnKzBg5yO+fIJENdrHL9S9SZxBazj93xwIlJnteWmWais/VxhkvD
         8FmrUVMIc23a5ZmlrfE8N4GczGxhgi6fz+YhHFwqIqPizOB9r5DYwf72uMhZwuvAYvIy
         IZYQ==
X-Forwarded-Encrypted: i=1; AL+hErGOZ6VwED/oxHzFH1d5wRpTyU+hp73P3Ly3RLzMTpKk7gibvdnqaArT41wgntgUdGEp7R7lVpBeuHWj@vger.kernel.org
X-Gm-Message-State: APuU4Z+gP/dhG2MTlmh0J6ZMQdSyeTPI6GrMd04wNGy8Vqhk/MRbapHa
	i4+oECG/JnbVL3wZEMHN0FqvgP0AfuC/AOHoxUegwzJU35B/N3FVgn5A
X-Gm-Gg: AZFdTZe8oJJARnA12Fp+02YyRd+s6ypd4e1qpZ4mDXAJII+4INEtx/tAZE32bw1sppM
	JFcwLAPcl+qN03uqe0yxOlHONy1Outdq6J+gB+FKJqesDJa00iw2HEMTi31swX7+1h7dvtRCA+R
	Dv3atPZsIqk68lM0wfqr0unn+F3yXcFDfhlOzyecoBrogYf4RFmV8BDJlKDA997X6Y0DLxBLkVL
	eT9Xf5Uxqz02j7bpA/xJOQ1ZWuqxb3ukCDeShVVQAjer4ssqlAqg9lPzdJIx6+jRBpDpflrWpFM
	RJeZJKRbe3jTyjR30bBso97S4bGVyejva9oK82DOVBaZrUXgO0WxrIjCMtqzSBf9sGFIE4OB/wb
	0hkrGWSJrZROFfVq0efasFptt1/6mIrsRkKZ7ypGYIKojLSzuhrv3rle8CctE9xt2UEWXN29y2J
	lrxVwLW3ZKfewhLvu2X2Os1EgNHQsiiw/P6mn6imG+Q+MB2ekSTCpQ2lqT4pyAmiT8xdEn1MP5X
	VQDDX2RwtY6JjfctXfSiyd5kOZQ1OLbnzNWl3FLPVF81CJEjvryR/kt3fGBscNn6h8Q+DGiHKBH
	/upV46Yk9zGjjY9jWLzE2pZyCADGw+uyGq7/szRFtQK/H6VL1zdF4V2M8Kx3k3+U+QTqUMd4dTq
	vtTqaeLMArQ5uPpr325qi3ZKHhd/T
X-Received: by 2002:a05:600c:3542:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bc34d4c004mr127845695e9.19.1797241573123;
        Mon, 14 Dec 2026 01:46:13 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0e290sm170031415e9.0.2026.12.14.01.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:46:12 -0800 (PST)
Date: Mon, 14 Dec 2026 10:46:10 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org, 
	imx@lists.linux.dev, conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v4 1/4] dt-bindings: connector: Add Toradex camera
 connector
Message-ID: <ukuow62iczxja64s25r22skg2gw73dll2nui3hxrr56wwcx2ok@7krklucjnw44>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
 <20261210-verdin-imx8mp-hmp-camera-ready-v4-1-cdd99c8793e2@toradex.com>
 <sashiko-outbox-261587@kernel.org>
 <3sdt7uhemzo2oiva3piagqfvkzz5axbc4h57gsreoqpvjdonsi@ihkograacajs>
 <20261211234102.GA2438715-robh@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211234102.GA2438715-robh@kernel.org>

On Fri, Dec 11, 2026 at 05:41:02PM -0600, Rob Herring wrote:
> On Thu, Dec 10, 2026 at 05:56:25PM +0100, Ernest Van Hoecke wrote:
> > On Thu, Dec 10, 2026 at 04:20:31PM +0000, sashiko-bot@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 2 potential
> > > issues to consider:
> > > - [Medium] of: property: fw_devlink does not traverse gpio-map nexus
> > >   nodes
> > > - [Low] dt-bindings: connector: toradex,camera-connector uses base.yaml
> > >   meta-schema
> > > --
> > > 
> > > commit f71219e77617983b4e772f46312d56eb51c457d2
> > > Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> > > 
> > > dt-bindings: connector: Add Toradex camera connector
> > > 
> > > This commit adds a Devicetree binding schema for the Toradex 24-pin camera
> > > connector, modeling its sideband reset, power-down, identification, and
> > > power-control signals as a GPIO nexus.
> > > 
> > > Link: https://developer.toradex.com/hardware/hardware-resources/peripherals/toradex-camera-connector/
> > > 
> > > > diff --git a/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
> > > > new file mode 100644
> > > > index 0000000000000..27fee3defde7e
> > > > --- /dev/null
> > > > +++ b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
> > > > @@ -0,0 +1,81 @@
> > > > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > > > +%YAML 1.2
> > > > +---
> > > > +$id: http://devicetree.org/schemas/connector/toradex,camera-connector.yaml#
> > > > +$schema: http://devicetree.org/meta-schemas/base.yaml#
> > > 
> > > [Severity: Low]
> > > Should $schema reference meta-schemas/core.yaml# instead of base.yaml#?
> > > 
> > > Using base.yaml# causes dt-doc-validate during make dt_binding_check to skip
> > > the core DT binding meta-schema checks (such as cell, GPIO, phandle, and
> > > keyword validation).  base.yaml# is reserved for generic common
> > > consumer/provider schemas, whereas concrete bindings use core.yaml#.
> > > 
> > 
> > with core.yaml, dt-doc-validate fails with "'gpio-controller' is a
> > dependency of '#gpio-cells'". A pure GPIO nexus has #gpio-cells but no
> > gpio-controller, so it can only use base.yaml.
> > 
> > Since the binding has been discussed before and was Acked by Conor, I
> > think we're ok here.
> 
> Congrats on figuring out how to bypass most of the meta-schema. You must 
> use core.yaml and that will need to be fixed if it doesn't work. I'm 
> adding handling of gpio-map now.
> 
> Rob

Hi Rob,

My apologies for that, I clearly had a strange misconception here..

I see that you already updated the meta-schema for gpio-map, thank you.
I'll make sure to fix this in v5.

Kind regards,
Ernest
