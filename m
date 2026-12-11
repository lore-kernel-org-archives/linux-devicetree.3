Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995317;
	b=YGcSubI0jdS0TZb/GONeR/w89TlJRGRmibOFPOBDavc/GnMxMPH5QR4vF8BMi/1/3sv0
	 0RvHmxmfhLXiQqGlcJxrqKvCwkCLdbWT0DrOazh1Th3t103Npal0vVGUprDRVEb3eGbNW
	 xBjPTUBsK3a6rD1X06sXB9rv9El3JkGwIPNSgYjKDr25+jYTEXExngwThLbSGqyWoBLVC
	 lcfaOgJNdOhcGWRm3ncNyZ7L3nChIHfJidsI0gsVaUuGGkeiSL6yRAxR9W++0HFGOdzY1
	 FKMULaAUYOmwLA/08a9OvEI4169KcfL+CCLXjhWb1lV6i3uxX7uYuP3UTII0L2pLpaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995317;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dmYJkQlMwKHj2roQIiaT/8hLy4i1Tw+bouE/cK2Av08=;
	b=C4hUgq0FSk920ga1FweF9pn6pDYXK51DgQf3/p+JnSFlmzHmbbKIlCqZdSkpEssStrHl
	 exsz+gjfdV9rbQZ4b81iCgJq6hDTWPnYOp/i1R94AxsaPBuS4VFlRokIbZJ0C7pStXsAO
	 0CMu9bX9noXLSIZBBL1l1BwmJPFtO+yTN6BhXoqShWbmK33FjG0Gd0ewsmD84HvgRoUZD
	 j+BtZrChjEqH7+aFjJH3jl7olG9XtL5KQBu79BFNMGcLC83zepUyvRUYWz/qxEEOHSgro
	 92jvyWjVmrfI7iSReqhrwvBIaNhwADNEXc7EgtR9kNCz8QyZ4pB5z+lugnamj0z6UjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfIWFgfF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A66606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfIWFgfF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAAE31F00A13
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995317;
	bh=dmYJkQlMwKHj2roQIiaT/8hLy4i1Tw+bouE/cK2Av08=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XfIWFgfFyxjIYapi28LgKihpHNQlR8zE7qq4nfJuN9A9cib6c31EodloxdMs4iIbz
	 FTbZKZi55mW8zJDbfWHWs6Vslf0rH9O/Y6tk7e7Vdc/LMr6ygeZ3/4ZN/r/64mjS0H
	 OiwWEitflCf22Id8Vv0umsC9X712qxtSbBQtnrg1RE8Ukao2NMVu9uoTZO9yxLdelb
	 In0tjD2AcstX/tFb10PFIqVpXHN+TdKmZ56cnH7P3GROyY1OOVGrn7dLPOW2w+4NtM
	 XOgcrH86X/xk4b8W7rCxFf5QY9ScPZ+SfU8oDv+j/ejRJXRujFWmweBiW8X5l1Hso2
	 5jQJvJg0bfxZw==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so442155e87.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:21:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF5mz/H1/aPLm6Eia2ic5dPoSNC5xpYIn5IkrlgjMtItl84V1ohzZpdos8B5e70POoyuMKHZgQryxA5@vger.kernel.org
X-Gm-Message-State: AB4q+uFZPATWFtu9fRba17MhGf5PPFWVDDPjE3DX3dda4jdGWHciYIlI
	g1ZTGvFsCyGt3ln4YfQ6uWF/HvOiJ7xOdVuGNH8B4QInzFFrWJgmNTMzr0SR2uksejFnGaUW2UR
	jESa4cWsITZmtER3L/fN8o/IHpmrj4+c=
X-Received: by 2002:a05:6512:110f:b0:5c0:465:3fb2 with SMTP id
 2adb3069b0e04-5c505462dadmr633998e87.3.1796995315737; Fri, 11 Dec 2026
 05:21:55 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-b4-mali-c55-renesas-cru-v1-0-af710f42ded2@kernel.org>
 <20261209-b4-mali-c55-renesas-cru-v1-1-af710f42ded2@kernel.org> <CA+V-a8tu-YJ8qSvzQ5p0ScS6KnZcLVzNAAoY-YXd5CW_UG0XwQ@mail.gmail.com>
In-Reply-To: <CA+V-a8tu-YJ8qSvzQ5p0ScS6KnZcLVzNAAoY-YXd5CW_UG0XwQ@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:21:43 +0100
X-Gmail-Original-Message-ID: <CAD++jL=hkSainFRFNKXgkMPr5QssaR2wNaFRDexHyUTjpZz+hA@mail.gmail.com>
X-Gm-Features: Aa3M54qRB-nxOFWH5qN3K5rW1T-0wQUQDGqsdsFO5jOUoxqt8dL_JVtxHemLOgI
Message-ID: <CAD++jL=hkSainFRFNKXgkMPr5QssaR2wNaFRDexHyUTjpZz+hA@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: dt-bindings: renesas,rzg2l-cru: Document RZ/V2H
To: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, linux-media@vger.kernel.org, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 9:57=E2=80=AFAM Lad, Prabhakar
<prabhakar.csengg@gmail.com> wrote:
> On Wed, Dec 9, 2026 at 12:07=E2=80=AFAM Linus Walleij <linusw@kernel.org>=
 wrote:
> >
> > The RZ/V2H(P) CRU uses the RZ/G3E register layout and resource
> > interface. Describe it with a SoC-specific compatible followed by the
> > RZ/G3E fallback.
> >
> On the V2H(P) SoC the CRU IP is not identical to the IP found on
> RZ/G3E. There are  fourCRU channels on V2H(P) SoC where CRU0 can be an
> input to CRU1 (and CRU2 can be an input to CRU3); this configuration
> is not possible on the RZ/G3E SoC. The driver for this needs to be
> redesigned. This work is in the queue and should be posted soon. If
> you have bandwidth for this work please let me know.

This sounds like I should rewrite the patch such that RZ/G3E
is not a fallback, simply?

Yours,
Linus Walleij
