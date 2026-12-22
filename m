Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966998;
	b=WcaVBtKpGu1Cd3Ug94DJ21jnAoTNN2HEgFNq1QUS9YHRSJY5GZS0o6hw/9hx4MbP3qXZ
	 GQOplNyGwPyS7hmxAMBFYHtXTh6m88a65P9UxomzaBRIXua6IUsk4KKHqHbm5GK3Ob88s
	 z87yD4gXqLjz9wXfsCG5fy21yUGPSAbyXsv8BIFjfpfu8l8f9Vkm6vbU15IOlgrchFP+V
	 /SNoe0A5w4q1Rixhw4mt7qUc7yUW+KKw66OdSqNrjZ3NzA+j7j/nC5GHwzZbMbfIqRm/e
	 xsiyapqLmQK7OH0Jim8koA8gxupbouZYm8QR32qQ5UehPocoWeJg+dDBeC3sdyUzX1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type;
	bh=jzve5RSxSYWOVLkooB2FKyxd2zSGH2+SVHsAzHW2efQ=;
	b=maTKJJcEyuyJ8vkC21PRlJJBeaB0xFziMvPkhxjuDFthMjJoqyzlA9pga4Z6tWeAFbHO
	 GJDW2uqyvd7uT9SxhMVRgHP1drVUPy3u2wC+Y2iNsoBUTrVzUDuBIh7Cxv9WRKeGFA62+
	 FUP38ZAE/5o4Ga3jb1/s8j3g7OHZyUb8c8J/SXO37t+ReI9sxp9K06JD5VAXVNZ2xNwWX
	 9oEZwLiUmv+lBFO9Uzkx+RqLJg6FczAUvQVuQu/uIqsYm+6LPbHcIv6kE1hKqgP8jaDF2
	 dD+pSIJDiFkOre0ptHyjuhYs1pIU4C6A+ShNVjKu26Rg0KyHPMh7NsLxEjozhpyATbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqPcnOqA;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71463606A336
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 19:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71463606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqPcnOqA
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f721f49a7eso7108545ad.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 11:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966998; x=1798571798; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jzve5RSxSYWOVLkooB2FKyxd2zSGH2+SVHsAzHW2efQ=;
        b=kqPcnOqA1vT6yCJtSOwCL+scj/7aEcVQmpiM2UXimU27oQILlP8H+rOI6RLEJ5C+/l
         /2U5Y3F28WjFdhyOTXlEtGfzIvixRRJ1pq2POU9o8ADs+jMT6LB8p3y5xyP3jKGS9gAl
         CuM0vbxpJOtPxAfV0KjDB+s/NcCWKsr1Vg6Le9xHuWggTChuwbUkk+CRL0/KA7jrEhrN
         kWcrRqjKss5Mgn7EZeaBaJLTMsJGv/vFiwRI2/7qGdDrMlFf625sBI3/LuVafQ1iFSWj
         VFo9NodKhbBiH6rTq0TSkR6uBfGPLLg2l8Qs5lT83Kz1yItni9gzV6usUoL5pX+VHzNU
         lAzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966998; x=1798571798;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jzve5RSxSYWOVLkooB2FKyxd2zSGH2+SVHsAzHW2efQ=;
        b=DTL7LQme8+7sP8e56PKeZdbShyOoOnoSI9EHL0Fk0CLk3YHWOOWMDEuah7RZHYyFtO
         3tG/ajIDlIPx5GPumEuORH9EkDKCOKstCVvckCTWIwXdLqYSzxapc6Z9N9HXcsbO5alD
         9x0bfdGg89SgPV/92T6J6Yn5j2PqnDF8sIEGz05vUhi/V/lfBj9qFArV+X+cIgs3dOQ0
         OcR2TOeQMJDzDpF8DU2SyrCmcvFwJB3qS0ztrQmB4CA8Y6EBG+lQhfTmcAj/beAjtz9s
         jq3A7f9tJoUhrJtVQqK7+SBzl3m4aUsNr11lvqsVoVDKOJ2T051nL+6dmgpkfQC8JqEs
         eMwQ==
X-Gm-Message-State: AB4q+uHrxuugdirLfKnSvqcqyZX0bbx1gF3n1/jV6gFortzfVSAAAGuY
	/5w2dCFrebL13MF007lAFEpoVEedaR74HKD1QdKnNhXiclxzmThtyYlP
X-Gm-Gg: AZFdTZcbsLUwiHbj3+d6FCpMNdB6gqmN2+sfewITV8hObIl6OmHY10O89w3IQXAjItX
	XQQXI5EQuYCy3ovutfU5YpfTFa05oL5WwX/OQOoI9Ov8sromvvR24c3PqdLoijg6Ik8zwAjUT0o
	EEPDFfu+nrDMLJfh32IZ4u3zEBgEUSbdZEhNulKsDmrYpx0cMUCpeIHwd3OIMi73pQhjAQYkKZr
	qXQj6RTBRps58fY6Iydq1w3m3jZ6wtjC6PMhc8ZcJJrle6XKcEc69/UDLRVeLYlZ+miKht2/5cA
	dbzpjS7Pbf25XYJnNayeeemf20ED1sG8c42wIt3RbIMEYGfWK+5opscMADLx3oc9mTHCoY8aEpd
	wONGRNIyaz3cecZ/LPxcvchmWxFBtrqGgAkoPpmA090E7D+AgB+KwtHjgZNQKn9jBcjEt/QzKjD
	0QZl2resGy6fsP7Fa71teKajfD4N7gBB4TTyvdf4Yy5B7h05luETup0oeFhNL1UGDH8mlj6PqR1
	TwQPleYZeIowOQbeGiKxLmTvk/WDj6SBAVz94REwHVtGJni+WE8xC20D8JDmPzsFrTRw+6XNNvZ
	Gv+KuB79YXNKtcfIZ2dF29deRMmokK6eFKdTwi5j3v0rCH3lJd3Uk2LIdz84RJM=
X-Received: by 2002:a17:902:d58b:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f77237b45cmr25451565ad.20.1797966997544;
        Tue, 22 Dec 2026 11:16:37 -0800 (PST)
Received: from silicon.doe.home ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462928c5sm8912724b3a.51.2026.12.22.11.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:16:36 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com,
 lee@kernel.org
Subject:
 Re: [PATCH v2 5/6] ARM: dts: zte: Declare nodes to enable the board's dwc2
 controller
Date: Tue, 22 Dec 2026 22:16:10 +0300
Message-ID: <PD7XRT92Qfu6e5sfX04GfQ@gmail.com>
In-Reply-To: <sashiko-outbox-283381@kernel.org>
References:
 <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
 <20261222-zx29usb-v2-5-24b72874c3e5@gmail.com>
 <sashiko-outbox-283381@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartgitm1HOIRTqRcTwntn8BrA";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartgitm1HOIRTqRcTwntn8BrA
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Date: Tue, 22 Dec 2026 22:16:10 +0300
Message-ID: <PD7XRT92Qfu6e5sfX04GfQ@gmail.com>
In-Reply-To: <sashiko-outbox-283381@kernel.org>
MIME-Version: 1.0

Am Dienstag, 22. Dezember 2026, 01:01:50 Ostafrikanische Zeit schrieb sashiko-
bot@kernel.org:

> [Severity: Low]
> Should usb@1500000 include a SoC-specific compatible (such as
> "zte,zx297520v3-usb") before the generic "snps,dwc2" fallback?
> 
> Per Documentation/devicetree/bindings/writing-bindings.rst, SoC devices
> should use a SoC-specific compatible before any fallback.  With only
> "snps,dwc2", future kernels cannot match zx297520v3-specific quirks in
> dwc2_of_match_table without breaking DTB backwards compatibility.

I have no particular opinion either way. Having a zte,zx297520v3-usb 
compatible for quirks possibly discovered in the future sounds like a 
reasonable precaution.

Is the DTB backwards compatiblity concern true though? An old DTB that uses 
only "snps,dwc2" would not get a device specific quirk, but it would work just 
as well as it does before the hardware quirk was discovered and implemented, 
right?

I guess Sashiko is right re "writing-bindings.rst".
> - DO use a SoC-specific compatible for all SoC devices, followed by a
>   fallback if appropriate. SoC-specific compatibles are also preferred for
>   the fallbacks.

So I'll put a SoC-specific compatible in place in v3.

> [Severity: Low]
> Should usb@1500000 carry a phandle label and status = "disabled" here,
> with enablement and dr_mode = "peripheral" moved to the board dts?

I prefer to not add a phandle and extra enablement until I run across a board 
that does not have a working USB port or otherwise needs a custom 
implementation. It'd add extra code without a clear need that can be added 
later (the DTSI/DTS split and per-board enablement aren't ABI as I understand 
it). That's not a strong opinion though so I can implement Sashiko's 
suggestion if maintainers prefer it that way.
--nextPartgitm1HOIRTqRcTwntn8BrA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsqzHobFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMywyAAoJED0TvMhUTxoi4TsQAJgyRPyVAK4AmpH0l+4E
RRBsnpPxGQEyA1+iUEmUDfSd8lYXIF8Lzsvc4sARO0dXPZ8IgTNtEVwMGnJt0EHd
jJAtAtvF4P/sLOI6Ba2JtFjzy4WBi24u5cxCPTS4j7qVZ+sc94joT6ifxLt6X/+p
Lv+PMsCFuEP0Ad0+X45bB12vTlW2JK2vvEBjfExUoXPTyI7HrTVakqesDDT18DaH
POFRe7KP1vcrGTlowt0xo8DuNvHm4vZqsNdFVE/KopTs8ztXVrtPWt9n7AER4oJ8
R2uooS5fktzYJZEzKsbsrKrebceYGfqAYdJGeVWcAaFGHE0GjcVbKZPnWJAA6t27
7g5lZAmN4KzdKO9nJOEcYBSimMq6DsmAhKHo32msy9WI7aQ7gZtWPXNm2k7w8GCZ
MO5cSlypDJOaNPRufpbA1cfLX2ttiZ4K0q+H19SjU1XbiiWlNickfM+HtqLCI4Ms
q15hVka6ZgU81gLInHQoRDlR/Svbh4XsGrLi0ts6NzKwc62VwjBrT9B3qi4T4zzk
o8NCZyvdzHRIw4J+DF2/K6J+IRbDR1BPFDRVoE1DQ7wp4eOSQyt76rpoBCQy9FLo
1VvScFD+gWfoQDe769HndOg8PnZziU/NMx+x1uc8KkzZAXNI49MRkz79AAfwl6Na
MmT2+VRACVplZinFgjtMNbyO
=hMba
-----END PGP SIGNATURE-----

--nextPartgitm1HOIRTqRcTwntn8BrA--



