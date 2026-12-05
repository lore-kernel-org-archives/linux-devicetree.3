Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511210;
	b=ewpHFJMFuleQVxwriSUhXiDKoCKp4PB2g39OoVMAg86/HQ3JkzRKDGVibX5qk8qxy8EO
	 5vvJpaANOOpYX39NUE0+fdH28RdC/K/k+Tkbd4XFlFdAiTFnzLZu5xKnp360PTz5cA4ns
	 wQoMwsZitcFJF8PCWnKsos0CcdS7Z0aqm6r8n70GJQDhvtahwFGLu0lLViwMQV8nk889w
	 rJ/1xXtw8X6hSvAFFi1TOuaFaQaC/5PdCsb/Ft3U++PcSm4o2Dvusa7/zxkhhJfZzj8DV
	 s2bvY7x2lqMX6nFf1h7H2t9tVBD7gtDAxqn1mqgXvZNz3GHD2+En430fCiyclJ+YlAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511210;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dq3cUc5WYkB2EjeCYICnkdO1BxoAMiVY72uH4o9pKpQ=;
	b=GtIQX9zRLt6EEhz7Edh+aJxqJmcGJaOJG37bffr4KjiDDzuOwCTQNUiWHCNosdSu+LPV
	 eRzxQaf9Ygbx77NH8ylosrKQTOSx88vfn3k4dA+0sqHgM9jFBjWUHRG4mCJ1VzazCi/pl
	 78bv0btXtbZruljIBwMu56IZuKrHM+RPalJxW60uFvnV1a8K0glUYLGs/fhVA/0/EZlib
	 D3uLIUI6i0yz2YoxdpYKMrZ0aF7f0jMKdUcC+/rBloTUdPuTFrRaFIjVgThymYgRUNfrh
	 yzVCeKev1yeJ+hbAaroV9Da/kmWyCZRAjCe8Bq+QEoezDW7silq5Q6Bvwxtm1RImgTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EoHO9ToT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7258606A31F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 22:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EoHO9ToT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AEAB1F00936;
	Sat,  5 Dec 2026 22:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796511210;
	bh=dq3cUc5WYkB2EjeCYICnkdO1BxoAMiVY72uH4o9pKpQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EoHO9ToTJpU8TltTS7pAYu1hanyaR8cELlrpFSNDQK9bGJRJ3OPRHqb+fJw48cdqr
	 KccHjw5sFqkyy6WmshYNpxV1E1sIxJXo8ZbLU5KcQiI3xf1eKFcHIl5Q0VMMoMBA+E
	 77+3UDi9hfNXf+H4qWJupsVoAg0EYpWgvQ91Hp+t8JXYKINuka2rye/kFQeQPrcG9+
	 FcsQZP9unl0XD5B08ObPfv2Ftl92ORQpFHIw7YzYPQiFrKNxM8T/uurhT3ni4cRpQJ
	 lNphU5RPa36K8wlVQ6FURgrLc6R74ax1+WCMpdf6NE5zWkUIhao1R42Y6OY4ERfpRv
	 TzdrRLW6Kqakw==
Message-ID: <sashiko-outbox-251972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] arm64: dts: qcom: hamoa: add labels to the CPU
 thermal zones
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205224621.950012-2-ingo.kubbilun@gmail.com>
References: <20261205224621.950012-1-ingo.kubbilun@gmail.com>
 <20261205224621.950012-2-ingo.kubbilun@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 22:53:30 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: hamoa: inconsistent CPU thermal zone label
  naming
--

commit b7eba319a6c9503d935bdc1bc1f963ac391ad338
Author: Ingo A. Kubbilun <ingo.kubbilun@gmail.com>

arm64: dts: qcom: hamoa: add labels to the CPU thermal zones

This commit adds devicetree labels to the CPU cluster 0 and cluster 1
thermal zone nodes in hamoa.dtsi so board DTS files can reference them
directly.

> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qc=
om/hamoa.dtsi
> index 443c1a5c212d9..cc7a89a5afaf0 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> @@ -9155,7 +9155,7 @@ aoss0-critical {
>  			};
>  		};
> =20
> -		cpu0-0-top-thermal {
> +		cpu0_0_top_thermal: cpu0-0-top-thermal {
>  			thermal-sensors =3D <&tsens0 1>;
> =20
>  			trips {

[Severity: Low]
Should these new cluster 0 and cluster 1 labels use the thermal_<zone>
prefix convention already established in hamoa.dtsi?

All existing labeled thermal zones in this thermal-zones node, including
cluster 2 (thermal_cpu2_0_top through thermal_cpuss2_btm, referenced by
purwa.dtsi), use the thermal_ prefix.  Using a _thermal suffix here forces
board DTS files referencing all three clusters to mix two label formats.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205224621.9500=
12-1-ingo.kubbilun@gmail.com?part=3D1
