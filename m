Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421360;
	b=dh8dNxi3RlpNVGcJtCe9Tq3HdcBrSgtYFVaIcAamP/Ayj9VarPjZeDs8PeFDuK/t7eod
	 Z7GQKecXfNJTnQeKtFK6loC8X5Pq3LOBjYxLXPykIuziK6LarjNZLr1psDOqjsYPYo5u1
	 qD3ZhkUPHFPBYhL6rTHqgTJc8oEpDf1IMK7p6w2RJRuMekwG0MuzBKOjdjWCmT9fyQq6A
	 JCKG67oWln0zWM5ANfiEjrp03T1nELoQQRH2m3UFPWZxgl4BA8pGX2Xy4FO1dUgDhvr1k
	 ha6QDxEy8yMkbGYr+b/Srk3DNogiEaI1aTEVWiCEUbhb/KBM65Tl+cXloY0c5tXp1hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421360;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XyoZ1dkjsvwGiYhDVvT+TGgzj6CLOQPmeySwjxd/QeY=;
	b=rPf3e5yR9f33eyP3BCH7qIljJGQrj6ZNNSi6Odhz31u3l+XJ99Hf4Bx4BoUGFEy18III
	 J6s5uOoGpA+ggdkZbSIYywsaVa/fUJiA0T8tL8BvKN/SQXwHtAQfMHDr10SX5Caj39gHC
	 ZKhZqsk+G16qYpuJr7FGecZw8QIHb/vUMYbBHqRDsBMdlNmeg+Ul9MftHzbxXpXazceYk
	 XFFlKllsnY9ZkKkrX2Zo9FVF3RY0kY6WYDEPqzwhxXH1FNGFOTcuPofAgS7/TFLQFAXjl
	 RXC1rEqW2cAZ7L/Bja88NFgd0pMfAvJAMuLwY85Q/KIKBRB2ZTdwnFIh2L1yN3kVgNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUWMM1PM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F320606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 21:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUWMM1PM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23CE51F00A15
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 21:56:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796421360;
	bh=XyoZ1dkjsvwGiYhDVvT+TGgzj6CLOQPmeySwjxd/QeY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CUWMM1PMkPseJO++1VafDI1Z3SrO4R5xI+co4J9QlfUH20boyi/MOcnSpPG5a8WmM
	 70UtyHsuAwbMq6VMJyC66EenrGmcrEzj8FcF/uj6+3SUmsROSnCiI/bGydz9TelCls
	 AZ5mq3aF1S6pjC7UsN8logd5mwhAW9GqkTgzSDL29aZzfH62WGTaD2Qw0EghPolK0d
	 +PsAhc5rVmgU7tzVKiQbrtclFRhoNUzSIUfetzNStTME/ldxfyeCxsEerGEn4p32Tm
	 4ywpsxKoqrnJH4pKAJLbOgHPY6s7/z/RqyWJmABHtc6QY6bkHRB35ED6COZByioaT0
	 ClpcvU0ZLQDvQ==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c07c7306e1so1306720e87.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 13:56:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGQto94R+yN54FjzYXLRu1LSIDa6lMWFIjFjvtXbpw1Qm1z1bBnanfZvHEV56g1BN3wX5Mi+VrTDujp@vger.kernel.org
X-Gm-Message-State: APuU4Z+wzSI7IxIATKnzzcCeLyFP0Y539Uw5heBNIuGjpDbstLBSV/wZ
	CgmSs+YzX9R7UoruEPwEKjc0+rfiORLkOJkYP61F/zGJKXksnFhyA4liUFFcsg0hjwCHq3/E59X
	LIOBDcg7jAz/1Dk4UBSUi/kFpX3p69pQ=
X-Received: by 2002:a05:6512:3406:b0:5c1:4e90:27d0 with SMTP id
 2adb3069b0e04-5c3861e5ac9mr939448e87.66.1796421358862; Fri, 04 Dec 2026
 13:55:58 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-stm32mp21-sdmmc-remap-v1-0-950e0f9abb43@foss.st.com> <20261201-stm32mp21-sdmmc-remap-v1-1-950e0f9abb43@foss.st.com>
In-Reply-To: <20261201-stm32mp21-sdmmc-remap-v1-1-950e0f9abb43@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 4 Dec 2026 22:55:46 +0100
X-Gmail-Original-Message-ID: <CAD++jL=hH1q5jSLHXFCyXzR6A1UQDZOG9OUriH3ZW_m8sW9rOw@mail.gmail.com>
X-Gm-Features: Aa3M54roWhvJCyV-eSyOblAzVA6oE-Uyt6bH5vwyRoliAy94wPt26HotQrS_4rA
Message-ID: <CAD++jL=hH1q5jSLHXFCyXzR6A1UQDZOG9OUriH3ZW_m8sW9rOw@mail.gmail.com>
Subject: Re: [PATCH 1/6] dt-bindings: mmc: arm,pl18x: Relax the reg size when
 the periphid is set
To: Christophe Kerello <christophe.kerello@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Russell King <linux@armlinux.org.uk>, linux-mmc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 5:20=E2=80=AFPM Christophe Kerello
<christophe.kerello@foss.st.com> wrote:

> The 4KB size of the MMIO memory window is only required for the PrimeCell
> ID registers to be read, so that the device can be discovered. When the
> arm,primecell-periphid property is set, these registers are not read, and
> the window can be smaller, as on STM32MP2 SoCs whose SDMMC window is 0x40=
0
> bytes long.
>
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>

OK makes sense.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
