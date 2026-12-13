Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797166370;
	b=uaW5HgazyJf2dKevG1YidM3hUno7XD6VzsWzWfzB71ZCii7c0AYELX1Zc8Y3DcXWRpit
	 bdWsAfVyoSM/kilMRHO9ZJFuf6jqBtUMRj0CePZ5QSn4ekAFhe37P7KXHk6cDv5yr3oqK
	 Lk7eiXnA0TF0yMNhot92Gf2DnF7ITr9oyi77qtYY6TLuVnkNuHkbREkohX4cRq/IOEwsb
	 hYhtVJin9WUK+yXj6BGBcPri9UGcEFKk2ff2YxB/zChFvFblrH+JdbJfiVaOmr0Lqhada
	 Z+OJYdBkH3jqhmxt7AHzU5Gma/G1tWTaN8o2jqzJozb6XReLdHuaV9vN7yI1f01bckw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
	b=Kp+G96Eyc0UYuyGcDEpB2HMBJagl904gjqPtYN0KnhwGltBVXqlAwh7oLrAqEysLMbmq
	 nfWndWkwGbO3P8ueAuZiaLt8zwG+eW9MAedLwVseT/EnlXcQn5rDPPuI+feHa7AXfsf/0
	 T4rnEEJMi5dtqwpDEVop9tGc67Ry8vOo4BbJcAVeW7l51lFhBbEv1nZuHAw2b+UlxHgfW
	 NjgKh7vC2fwDlWr+VDthuTEA//A2AqN/8bMGS0xqMTN2UvtYRjBPQ29MZVbHXe2fxIIWC
	 kPmyLlNUOjYILX2QKJXurLIch/ZgI8YZuCnXzPGQOjcHwMyNx7XgLcRWOtFLXW5lLkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0JBVL4O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C923606A32C
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 12:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C923606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0JBVL4O
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b0d126f631so20449847b3.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 04:52:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797166369; cv=none;
        d=google.com; s=arc-20260327;
        b=OuQA5ei77ZnNPZpHGgsRh3Iqltc+OpJDlVSyLkAj8sweFqkct//IOR+vECaIp5mFAL
         U8ci1nbrxR6R/Nb6ihXN05fM1HHMlbUJJpimqn6Ij92p8FQGBYqkLlJw80JMpX3bPTq9
         kYsP6Py3cUGk7th3Ix3zTL6cTYiANx8nCPfqBKu8qrMvkmzTH2F2wHFoNXmGoM7Ol/K/
         4KBx91W0GN5mjSrNtnc2zM0zRcn8hlP5eS9hrb7HWEklfXj6KzCLwtafsFXfAD9OEjkX
         GmwoIp7BFn7iOCJJGxBlxoHo4je/sEppkuIgnC7JrVPd9OwXmB2jue4TqdxRpiZeiYSw
         F1Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
        fh=Hh4orj/t/gFKT/qwoQbAI1LlcrzvVa3y2G4V2OQacNA=;
        b=nrA4nM1DDERnC7+i1vaMap60Qb67pEXsE78KbR72BnNOHilP4ngpFutZgnyt9ojKX4
         vW06VXVjJBdZThiKw/QdkmII6n40ncXQvcvaJaZroFSuPwOUGAioDaKhBCwqWIbMU+ni
         6sx1Tw1eOU0KYMnydqdT+A6gY99bzx3p9IfBlWJEPezFmb+Ne08xUlIPecyck9pm9FDo
         ZCDEuJaLTj8WgrZBfUNAKwK96Qxjw5EH7ygfqH80UGNsg+nw5oNO23MLOkdO7atpCXQX
         296jgyb+fgUXR3IugwNZ3gnJ3rNF8RQiB6+R1KfPK3drhO2muXOmy2GnZF9+IAA3VG7d
         utlg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166369; x=1797771169; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
        b=f0JBVL4OMxpwj+Y0SYcn8bdZpChfFkRcaYk3dGHcB48dusbYPKCZdx1F+ok7ZXuaQw
         ExJVrpNj8b7rttwl1PCtppekLcDBxOB8iIlS83iXq5rp1+HgNoGiWY7xGsrYLjgmQ/+G
         MYMLgjnFWzokQJf0LQh7v182kdlAjOrDA5DRB4QE2DPQhMblmDRPjalWf5mLXrFVrfxQ
         U3xN4aEK1mQe3+swRmCgm//RWSLI3oofihSoP1lef8XFdPxfKIMvXHvj0hSB1e6Yxoft
         5kQSmK594CNf7LB2nFZlykvhzfF6KQs/F99zfJifUO8KNxX6rFCHeUBHVSbypvVRyKvg
         o2pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166369; x=1797771169;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
        b=Do2Bjixpf7Ut6ZDMvBUWSVmX1z3wLJh1QQJcwIqpcyNZQt1mtWUgTnZM2c5EmGmudj
         7FiXhe2RSPdmiCBB8NPIUqTk8q5oDoo4peUgZ5MdSL8mwvu18Jdfsa7/X/TFt26ZiXFp
         CTQUVkC3O2ARN6FsQjzruDJNODgIzGlGk7kPysouacu1Tf326odDSHNl0VtrjkgwnGZs
         p30YYH9BYZ3UURGqTLRBV8uFnon77AnstYERvkGLBXB/l8AmxfhnVdB5Kh/EpGSClv24
         6aV5pmaORXYGTqEUXAyp+VKeK4b0WxaNh7wFGFtIXAHNPFUKgWdBgbGHw9A22hkNvg2n
         5E5Q==
X-Forwarded-Encrypted: i=1; AL+hErGyuN83eXve9sK5y0qm3Dmia05mqlLZ4seIg1k1P/RO3JOTdSU8Dq/jZVSjWmm5cX3B5YhqQXUZBpB2@vger.kernel.org
X-Gm-Message-State: AB4q+uEhDoXqp4+mtVbkUNabxn8p31THJzPoJyFWSyAXvmtEhYsYaSgk
	WXscZh3mqq21+MODXXNiadAHWPXa6UiAqngcR+ltdFgn5dsTNqO/nMJCop++mc39d6nc+7wL/VF
	S69kDc6trkvnO/wIWWKICksQQSSVnBzc=
X-Gm-Gg: AZFdTZeAh9FS6+0Q+JRB5vmnq8h7GGTFl5kg9BLP1oIEvdWZZiWSYtJh94EO6iBF9E2
	segkrSPVFMW9RhGaK6Xzzy/FYKAmy6WveVnQiZW5R/kKwSSJXr/wnCp0GX0K26nyfXD7wJswpSl
	C+G2ykTSz+a6/q+q1/HCBztgYwBLkF+6B8ozEvlwEYTqwyCD35gckxZ4880y0t1k45wYHy2S5u6
	uq9TtiP6HbnjwcjTiQbaC0gcJvB0sEMnlsD/UTSIw7W0v/K54nAoA+KQ/6Z/+g77BZU6REhd5J1
	SpJUw2FRL4hIpq0N5bO2/1oswXCogLRKrfWb+9eOed5WvcYZAN2uW1QRIlw1hj4pprgioGA+XFq
	K6V4aa9aax81qIi8usyHue4AF831/nK8QErx2yF0=
X-Received: by 2002:a05:690c:6e83:b0:8b1:7346:f1a2 with SMTP id
 00721157ae682-8b7777fdce3mr13846567b3.28.1797166369171; Sun, 13 Dec 2026
 04:52:49 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-4-prasanth.padarthi10@gmail.com> <20261207-tweed-excretion-df315bcd8634@spud>
In-Reply-To: <20261207-tweed-excretion-df315bcd8634@spud>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Sun, 13 Dec 2026 18:22:37 +0530
X-Gm-Features: Aa3M54qsDsivLKZ0R-xL-YVMVH7-0PZvOcxsbCxCLVIlRlIdGLMngsm90yZaQ6c
Message-ID: <CAMFFDGi3TQcu_hVQ14oGzUjPEU4JUwvaz25jfQLXvvHeT=_2zw@mail.gmail.com>
Subject: Re: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
To: Conor Dooley <conor@kernel.org>
Cc: linux-remoteproc@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Shuah Khan <shuah@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

You're right. The RFC driver doesn't use aspeed,scu to control the
SSP. I included it for the planned reset and DDR-window setup, which
is still gated on confirming when outstanding SSP DDR transactions
have completed or been canceled. I'll defer the required property
until the driver uses it for that sequence.

On Tue, Dec 8, 2026 at 12:27=E2=80=AFAM Conor Dooley <conor@kernel.org> wro=
te:
>
> On Sun, Dec 06, 2026 at 11:53:01PM +0530, Prasanth Kumar Padarthi wrote:
> > Describe the SCU and reserved DDR resources required by the AST2600
> > Secondary Service Processor. Keep the lab firmware layout and window
> > size policy out of the binding.
> >
> > Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> > ---
> >  .../remoteproc/aspeed,ast2600-ssp.yaml        | 35 +++++++++++++++++++
> >  1 file changed, 35 insertions(+)
> >  create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed=
,ast2600-ssp.yaml
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast260=
0-ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ss=
p.yaml
> > new file mode 100644
> > index 000000000000..abc9496f022e
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.y=
aml
> > @@ -0,0 +1,35 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/remoteproc/aspeed,ast2600-ssp.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: ASPEED AST2600 Secondary Service Processor
> > +
> > +maintainers:
> > +  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> > +
> > +description:
> > +  The AST2600 Secondary Service Processor is a Cortex-M3 core. The
> > +  system control unit controls the core and configures its DDR window.
> > +
> > +properties:
> > +  compatible:
> > +    const: aspeed,ast2600-ssp
> > +
> > +  aspeed,scu:
> > +    $ref: /schemas/types.yaml#/definitions/phandle
> > +    description: Phandle to the AST2600 system control unit.
>
> This is listed as required, but has no user? Something is off there.
>
> > +
> > +  memory-region:
> > +    maxItems: 1
> > +    description:
> > +      Dedicated no-map DDR reservation for firmware and data. The DDR
> > +      base must be aligned to 1 MiB.
> > +
> > +required:
> > +  - compatible
> > +  - aspeed,scu
> > +  - memory-region
> > +
> > +additionalProperties: false
> > --
> > 2.47.3
> >
