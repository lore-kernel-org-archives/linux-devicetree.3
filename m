Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069647;
	b=bnATWRyCaGrVurrCPjRvkuWyLdziMGDlEJjorIriS0Z3A8i7HTJgUHCArHBZveEJQcpk
	 J5IvAxndQMzavhhKUlkiOseOlPM2mqmKhj7RxC2fxFU8MhtR+KRd50Hym047VQ9Ysqe/Q
	 ZJuULyzrhaVXt0vSyJYRYEQrWma63mg5FI96DroUMXH4RJqqJ5moO2W4CADQGxcBSRw9Y
	 3XffWeknUfqIn0ErvICc6MHrPx/bOr2QlAy/26vqN1tzg0+JT5mxZ9QmqpQw3KfemCMJR
	 CM3q4wQ32/UOqANDJSFPpAd7f/cynd4mKV0i4fewlrxBnwwBvVvWBqFhTdPnxCPqZCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4jS/qnc6wTJ0/lJUQHvVhJzY5Nd6rPqjwaVZVmvJq2g=;
	b=SICceItFqKwpVG87/CNQgKdmYjWlUPQJ2KWA6tgnizoFUNmFxLbri2mhuFEgafk7xmHD
	 4bDFVglXJrf4nwF9hqKwHlZzt/5t+QG+Z7UeUx+t83aVbuMtOREwq5EreRRMov2ZQ3JRn
	 Sm7vHKzz9855HW3h9q2rEielpBUvaEZ9whh28U+c8W4v+wJ9hLpblCB47Jq2eN3L5bwRF
	 B7yiubi9rSN/F+y7wilf8nvU+yuw8JEd2/IH4NJObf2Ww7kWFguWRimsx2sjKtLCmEitP
	 2VPXEfVDh31vVrl6VmdueYSTX1VLnWrmOl+Hdu9RKxaI+pKMskG/HeEn8qY9FOLw0mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTpS446a;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDCD606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 20:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFDCD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTpS446a
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5efe82316d2so1411554e0c.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796069646; x=1796674446; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4jS/qnc6wTJ0/lJUQHvVhJzY5Nd6rPqjwaVZVmvJq2g=;
        b=XTpS446a2xE+dnUAU9g9e7H6RG9NrjLYeamGe3PJeNALuJWaGtEQ1V6IBcQVfsPESZ
         XQM1mzySyHZ9/PL78opBwSnvgBJb8rdOCabhnMu1QkDUn3PHy19arD+uihhzQOHODsEF
         A97oIczJggJ0cCyQtElaqHYUU968jxb1C/B673wiSwGn+/6J4o3OTgjUJ/ksYx7knqVA
         QzcHS3xTXFzy6LoF+AdTG7gtnLWm2bRLrWsKmyxKe2HKJnMwS+Vsh8WIbyRI1rBCOW5S
         gBYLzOx6g9O4qq5C1KdxqjcZMlrYPWsDPlM4bG+pkJCTxassiU4I7HyCJo943Von4QxC
         ohcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069646; x=1796674446;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4jS/qnc6wTJ0/lJUQHvVhJzY5Nd6rPqjwaVZVmvJq2g=;
        b=M6LuS9gGetNtUDjqEISBExhliDO5/64Tkq3HPSJYLGpCPVhEtAXSwfEDEXGmzkpdKj
         qGliVheS2vt9uAfc/3Gu5dkqtAybZgLasbDB6bsInAzb+6CdIr1wNCKl5biR5Uipx5+2
         jBgNsorxmb6eI84/ivPtezbDyuj18qAPQW+2BKM0cN0Gv7WyaQqoIchTrKc7l+9dNc6I
         klZ4RwbFISANYRSQCpnXmnaepz+fQSGUxKP9swyniVDkEf/rHd/pzU5T/DyIQNkA0FpH
         ajhNpYEqRXoUJa1PR7JFSb+aurmjJlMbq7BlgW7lSVyYqX9vN+KTlRi4Un/Bf28at9eF
         0emA==
X-Forwarded-Encrypted: i=1; AL+hErEQ8e51nsnVin4Co3N9hcGA74g1UwmX/CCqEH26OqYPPNr97Zx1w1YGzSE/3ogDDTwkh+xbklstWIOl@vger.kernel.org
X-Gm-Message-State: APuU4Z9CZrzb28kqSAR2WZ+uMkAAPAFs3MfDUjGfUI3qtDz6LwazLtOM
	d7S9A1PeCTLCQoQ4aU7TuhZUC+2297eh1XBUpkNdyLcaDnO8nDaWZlFc
X-Gm-Gg: AZFdTZfjM8XD0IUCy0GrCWO1rM03XHOauKGY89PESigBV9hYo3A5kRXhOM3vUfQNtng
	BgRoVdNPuAUcfwJgx9feiHq5Q5rnTRYoelRc4cPEgUr8GcstIm9GWFXVvC7KEWkVQUkpLx86kEh
	6cQdNjzP2ziCmNNwHzMiqRoBAYwgxw+yZ5LiBop+eWhcKbVBpH+JRzryyJFo/9ZWTMt3sv5cW91
	jAdX2PNy1eHGssAiQ494g4QuD6M3l3ig4fHNyCiu0WD6tFfmK7LdTrvE6NlRCpLwOGKXvtKqvqk
	U045ogUiYLbcoPL9fgr4hP1bkRAnzIC5OfQrOtZH5E9I15j2pd9DuUpJgzXo88Ojogmsha2Qxd4
	0r+mwxxd+smuFptb/PZIBQd+Fdy48I4isu+OzzFEJtKlvRrQRYtNwH0MdE9I7DINfPonbEp6S5E
	saNExVqVRO12fhWKjYif1+nf2kgREkQHkm+qwZd/l6NOZ5rs6LMPWRIZHa6h5I8Sd25PYavE6n5
	Fymm7AGMTPEYmCrACJ8129xQbzLguxtYeNVOb45hMm/fzR6hvgPqhKOGHR98pMwWydoZSLgWbTa
	avCE+im7XXRGcH/Nk7V4ybKXsdK2QgwiETlm
X-Received: by 2002:a05:6122:180d:b0:5ee:5a50:be0d with SMTP id 71dfb90a1353d-5ee8adf698dmr15799926e0c.1.1796069645714;
        Mon, 30 Nov 2026 12:14:05 -0800 (PST)
Received: from localhost ([2804:30c:915:2300:82c4:399b:a3d4:4b54])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5eff2c9b4c5sm2104948e0c.10.2026.11.30.12.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:14:05 -0800 (PST)
Date: Mon, 30 Nov 2026 17:15:36 -0300
From: Marcelo Schmitt <marcelo.schmitt1@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux@analog.com, Michael.Hennerich@analog.com, nuno.sa@analog.com,
	eblanc@baylibre.com, dlechner@baylibre.com, andy@kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	olivier.moysan@foss.st.com
Subject: Re: [PATCH v2 0/5] Add support for ADA4355
Message-ID: <aw3ZaJTDA6Fl0BdO@debian-BULLSEYE-live-builder-AMD64>
References: <cover.1795816065.git.marcelo.schmitt@analog.com>
 <20261127233250.30bb880e@jic23-hlaptop>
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
In-Reply-To: <20261127233250.30bb880e@jic23-hlaptop>

On 11/27, Jonathan Cameron wrote:
> On Fri, 27 Nov 2026 18:51:32 -0300
> Marcelo Schmitt <marcelo.schmitt@analog.com> wrote:
> 
> > ADA4355 (and ADA4356) are programmable transimpedance, current to bits receivers.
> > ADA4356 main difference from ADA4355 is the set of configurable transimpedance
> > (Tz) options which result in different scaling to miliampere units.
> > 
> > Change log v1 -> v2:
> > [device tree]
> > - Added explanation about why the parts can have a fallback compatible.
> > [IIO]
> > - Improved backend interface documentation.
> > - Fixed mistake on the scale to mA.
> > - Made reads to the mA scale also synch with scale write operations.
> > - Set buffer setup ops to enable backend channel.
> > - Enabled vcc supply.
> > - Stop calibration on lane calibration error.
> > - Removed unneeded includes
> > - Alternative in_range check.
> > - Declaring loop counters within loop declaration.
> > - Unknown chip ID message update.
> > - No longer keeping extra IIO channel pointer in state struct.
> > 
> > Previous submissions:
> >   v1: https://lore.kernel.org/linux-iio/cover.1795003864.git.marcelo.schmitt@analog.com/
> I'm sure you'd check anyway but for anyone else reading along, Sashiko
> is not at all happy with the binding.
> 
The suggestions seem valid so I'll probably apply them all.

> + some smaller bits in the driver parts.
> 
They make sense. Thanks for reviewing.

> As such I might take a somewhat more superficial look than otherwise at least
> partly due to my 483 unread IIO related emails.
> 
No rush. This would probably not make it into kernel 7.4 and I'll be taking some
weeks off. v3 migth only be ready in late december.

Thanks,
Marcelo
