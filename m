Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002011;
	b=qSqRYtQuB/7k9mOIUw2mlceeRgsDejjDAKC9NN6GiyjE8bqS2a2vsiM6O+habi8MmPxg
	 uScL987aW5ZTgdXgYpIwTSNX2YhdymFQlqWFXCKrK2YZROwLp5peOYMHnjQtfpbGJtxQj
	 rwAZSTBmaI3B1sUPuUubjYQ6ojg9HGDHJqxfD7wX5WOfs/Qx8qhhIR+A5LcNMaV3O2EF+
	 ZjsN26xzvFamxGf7sTTMOvL9Hv4gd63BYXrJ0vLXU9I2T6fdNz2fNs3NHx/ZeM17eHn1D
	 DE3omyqenIBK/cjLt6Sy+9ctNVAcGGmrX21+i4CuArES5F8yf5vxS4LXSEZLbznCsXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002011;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nu0JjaMUNddHT8QpzlNxBu7dAinaiWuk8AB2sKp6zLA=;
	b=uyWd37o46NMzNgS1UKy7DoE39b+OHxylzWBYID3f17170ltR/+VQbxvELwbG8D9NAW+h
	 SymjeL0RVEsXQjtTkNICISCDRux6KcZyS4arWZBrwMHLhQKuz62j9+KZeU55sTFe8g/2H
	 0voksfRYzWq/4SHRTQMsTUTMR5sLNH4/TEz/7x42UKwfZQt3pBe2r+J+wVmICizTUZoR8
	 LoGYI8KGSjE9xtIfyExyqt0lG7M2A/xEVBv7NTPnYh753+pRai8vF3bszqaJWVPwiMtdl
	 WffEayVtwCopmGG6p7MSjN+6n46ONa7oHrUdTR2PpBPV+n2580+nM6TU1oDA0jDpnng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPjGyXRM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D99A606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPjGyXRM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A6231F00897
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796002011;
	bh=nu0JjaMUNddHT8QpzlNxBu7dAinaiWuk8AB2sKp6zLA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hPjGyXRMtmuXcDFzUqoUi2qnNEaeg5sHmK6xh5jNullob2LyxIqsDU8Mf5Lp1Lz5T
	 BBGTroGBfsOiaH+omYiCkAW56GXQULZ6z6tT4TR/8YvwZyjR4mdCcDyGmc14mfEkVH
	 jdxpGs43UtWwnZDkM2+m+kFAIP8c0Obm7Xy4rGOYJZbfc1M1QH8jiXhqGVTDwnJ2t5
	 /qX5Af8LnKrpFw26WeW3jBJBLT5/TLQQC0K9iYzLRBY7GpjVfEQ1pucNeea0C7B5Y1
	 lhGYZd5QonU9pFAAwqHWAnWkY+eqshR3LXG/5fyjRDF+RqiQ6mJ6YNoqioPc4WxJys
	 8O+7M66eyTiaA==
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo508071f8f.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 17:26:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGx94ONjoz0GzheX9TrkZshqadxWmxBDt9idd3w/orawhxL1YWbjWaB2IGU9ryrmzH+jcaHtWczuQwG@vger.kernel.org
X-Gm-Message-State: APuU4Z+gjICEReSuFRO0Es9st7796V7L9rsw2kTH3R/k8ohhhVS7e71g
	DgtRsSD2zdO/Y1vZ0h0IBMFn+L+EveMT70PvMhSLGRjuTEfHUScK9qrUYnU4xxXdP24u3L/PhKS
	P1IJqr++alNGhmr2MEf7ViFwO6fyPsSM=
X-Received: by 2002:a05:6000:1acc:b0:4a7:a8f:5297 with SMTP id
 ffacd0b85a97d-4aa57b91bbcmr69171071f8f.19.1796002009747; Sun, 29 Nov 2026
 17:26:49 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org> <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
 <awujpqBwzap2_nF4@inochi.infowork>
In-Reply-To: <awujpqBwzap2_nF4@inochi.infowork>
From: Guo Ren <guoren@kernel.org>
Date: Mon, 30 Nov 2026 09:26:37 +0800
X-Gmail-Original-Message-ID: <CAJF2gTQLnAkxB5nGn+69ZqqphCVgnRdofa99agonKWdkVs6nRw@mail.gmail.com>
X-Gm-Features: Aa3M54pw_DpPju80yBKh4i6c_Psld7S8kWqatkhCE7ZVNIpvlTUQeD_fRX1UT-g
Message-ID: <CAJF2gTQLnAkxB5nGn+69ZqqphCVgnRdofa99agonKWdkVs6nRw@mail.gmail.com>
Subject: Re: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
To: Inochi Amaoto <inochiama@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Inochi Amaoto <inochiama@outlook.com>, Samuel Holland <samuel.holland@sifive.com>, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, Chen Wang <chen.wang@linux.dev>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-csky@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 12:03=E2=80=AFPM Inochi Amaoto <inochiama@gmail.com=
> wrote:
>
> On Sun, Nov 29, 2026 at 03:25:21AM +0000, GUO Ren (XuanTie) wrote:
> > Add the "csky,c900-aclint-sswi" compatible for the XuanTie C9XX SSWI
> > device. The "thead,c900-aclint-sswi" compatible is deprecated.
> >
> > Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
> > ---
> >  .../bindings/interrupt-controller/thead,c900-aclint-sswi.yaml         =
| 4 +++-
> >  1 file changed, 3 insertions(+), 1 deletion(-)
> >
> > diff --git a/Documentation/devicetree/bindings/interrupt-controller/the=
ad,c900-aclint-sswi.yaml b/Documentation/devicetree/bindings/interrupt-cont=
roller/thead,c900-aclint-sswi.yaml
> > index 0b34ed5b4639..edaf3af49912 100644
> > --- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900=
-aclint-sswi.yaml
> > +++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900=
-aclint-sswi.yaml
> > @@ -18,13 +18,15 @@ description:
> >
> >    Following variants of the SSWI ACLINT supported, using dedicated
> >    compatible string
> > -  - THEAD C900
> > +  - THEAD C900 (deprecated)
> >    - MIPS P8700
> > +  - C-SKY C900
> >
> >  properties:
> >    compatible:
> >      oneOf:
> >        - enum:
> > +          - csky,c900-aclint-sswi
> >            - mips,p8700-aclint-sswi
> >            - spacemit,k3-aclint-sswi
> >        - items:
> >
> > --
> > 2.43.0
> >
>
> Hi Guo,
>
> Since T-HEAD C900 is marked as deprecated, is it better to also mark the
> compatible thead,c900-aclint-sswi as deprecated.
Yes, I would put below in the next version:

--- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-acl=
int-sswi.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-acl=
int-sswi.yaml
@@ -18,8 +18,9 @@ description:

   Following variants of the SSWI ACLINT supported, using dedicated
   compatible string
-  - THEAD C900
+  - THEAD C900 (deprecated)
   - MIPS P8700
+  - C-SKY C900

 properties:
   compatible:
@@ -27,10 +28,15 @@ properties:
       - enum:
           - mips,p8700-aclint-sswi
           - spacemit,k3-aclint-sswi
+      - items:
+          - enum:
+              - sophgo,sg2044-aclint-sswi
+          - const: csky,c900-aclint-sswi
       - items:
           - enum:
               - sophgo,sg2044-aclint-sswi
           - const: thead,c900-aclint-sswi
+        deprecated: true
       - items:
           - enum:
               - anlogic,dr1v90-aclint-sswi
@@ -82,7 +88,7 @@ examples:
   - |
     //Example 1
     interrupt-controller@94000000 {
-      compatible =3D "sophgo,sg2044-aclint-sswi", "thead,c900-aclint-sswi"=
;
+      compatible =3D "sophgo,sg2044-aclint-sswi", "csky,c900-aclint-sswi";
       reg =3D <0x94000000 0x00004000>;
       #interrupt-cells =3D <0>;
       interrupt-controller;

--=20
Best Regards
 Guo Ren
