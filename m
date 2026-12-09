Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832175;
	b=hlaObPwyddZzjbiDU6NeyHYVui5HoYooqK9GuEcO8Rz2oWmm6EiY+pZA5Badb09fIveW
	 eV9ilXuj4ijVG1TTddWVsPIwKu/rrKZRhNFPilvijDpWFkiEDHZ6+kDi7Jp+e4IxvkaUT
	 sYPDPA0kj5w2mItmNqR2Hv5J3XcN8hFEgdAnLNWZpIDs8uW70lsCZrzUeTI6xZmRofAAB
	 hukCUGWbBsf6ovUqPn1TLYnaymfV1MtGmwtFi/J35FnV0Hd8Nun40S5SnAnFQABEaWfPn
	 +mTdrMlJQeH5babcQ9kmw5cc9gQkDp94wbalhfBK+J+aawzgTcjt1YDZI0mfi0dDb6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832175;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gUBsXh5/diX8qIAPbcaidWMNaXqdwmt0QTFZYBCF45o=;
	b=bxWdS2BHgEZ92rS5NHjb0dZIWIClfqN65kOob81pqnFEP5P0FMnK2xYEvyYx6QPTqfGb
	 7qCVnzumDbn8y8q5N7GGZ7Z8hASsYvCta534kU5yIiQ+YmeoqNE9gkdZHkS+HHvbCtmIg
	 Z6QnFhvwGrnTXmMhkDGXTGJNxk8j+PVE8+tnXu39db7aJ0a1zVgYqVQcjgBLh7BT/Gadu
	 47ZLQ9Objvv6hx5u51DlJEgCDv8xTS20N3uunfF+1KKPE+8eYTIAUSh0IMl7fmehhywsl
	 iRP7BGRNK7TiyEjGC1O2JVbpMPKL6Fh8Da49Sb0KjljzeRi3SMTPBOz4f/ujoO5HOPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tjrjsl58;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D6E606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 16:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tjrjsl58
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13B911F0092B;
	Wed,  9 Dec 2026 16:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832175;
	bh=gUBsXh5/diX8qIAPbcaidWMNaXqdwmt0QTFZYBCF45o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tjrjsl58NT+g5D96Fvci0Sje3rLU3c5exVXCtV+q7nh5KghSYE9/yXfwJTsh8UJk+
	 3ZRAjMiGb2q+m2Jg1xLso/mmkbK7tvhEmmxgivUFqW8AV/VQPdfzEf8K3PTeXu6Z6i
	 /tLfNMpua8+m6AW9m5gnSMUzwnKslwmY8+I4JW5+J48Peq+0kQCXQCUeHLaF+XJy/7
	 M7Vv6iGsbd5xHLWaMV7GDR/mcVuzeSoJPqaR9wMZIIZQakhKMRnlewx41FBmhcfN+p
	 sFCDbDrGeE0ul6FZ8kd0dIiVQ8cSI7zFXdcENDXPK37sfvoVC8Qd/ceTXxrVPzBGvw
	 SfGdKD/ippzQw==
Message-ID: <sashiko-outbox-259124@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: display: panel: Add Renesas
 R63350-based panels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-renesas-r63350-panel-v1-1-7b15fc57c50d@proton.me>
References: <20261209-renesas-r63350-panel-v1-0-7b15fc57c50d@proton.me>
 <20261209-renesas-r63350-panel-v1-1-7b15fc57c50d@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:02:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display: panel: unused panel_in label in
  renesas,r63350.yaml
--

commit baa7586816204a7f5fa9dc4d349464d230598a6e
Author: Devon Openheim <devopenm@proton.me>

dt-bindings: display: panel: Add Renesas R63350-based panels

This commit adds a Device Tree binding schema for Renesas R63350 MIPI-DSI
panels and adds a corresponding MAINTAINERS entry.

> diff --git a/Documentation/devicetree/bindings/display/panel/renesas,r633=
50.yaml b/Documentation/devicetree/bindings/display/panel/renesas,r63350.ya=
ml
> new file mode 100644
> index 0000000000000..aedcf362090f2
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/panel/renesas,r63350.yaml

[ ... ]

> +            port {
> +                panel_in: endpoint {
> +                    remote-endpoint =3D <&mdss_dsi0_out>;
> +                };
> +            };

[Severity: Low]
Can the panel_in label be dropped from this example?  Nothing in the
example references &panel_in, so scripts/dtc/dt-check-style --mode=3Dstrict
flags it as an unused label, which new bindings are expected to pass
without warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-renesas-r6=
3350-panel-v1-0-7b15fc57c50d@proton.me?part=3D1
