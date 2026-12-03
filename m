Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269740;
	b=jChiIdhGWXQBdVbJipPPW3OHMetm/+5z8/VvDR0CV8F8Cp9k6ZtuJEFDhbFa7Mp0z660
	 6CGayGACiacYzKK3EnWUOipFxJkFvpyphvjeASe/eFyowDPJsSoLMzmXzClt1fiOsY8UC
	 Ito2zHAVXGHwoFydpHB0ruYwJ1PoS/BAPiTmZJVF5g7Ao8KfnsL0fBi0kyjAuGhz3TcPU
	 qmL7u+FmoeB263MEd8HPwcMI6Vi/SvP+ahhTVgo0tlScaS5eumuRD+uZb/SSUSC06ajrn
	 cKeugCtL6dD47CKDIRwDqI1Cfb0SjMLB31PiLk6JTx2BQxZRuIrJvObPHw+lD6UXbFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269740;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ghP8k2DBkYFth0mNNrCvqGnmu5/ZkPmw1BycCW3Qnx8=;
	b=4IwkPZrjH2IN8S+bQ0IemOVgBWUFEVnu3yxXWaqc9GJCU5a3SH527BLqY3uV8UMwK8A7
	 UlAtsqn/q/G0CKvsXmDxmFoMXCCcc+aXos1CYRgzWD2uLKiGwtHGz/pxR4rXXpeSzyE9x
	 e1vCQGuiwYoFG4USDQHU7pyLbeZsWY4+o9bDNS7oa/crXh8mzpD7tJ2UkV4BFo0ukX3g2
	 FVxcit4uYhG90C4j7AFC15vnetDX8E7au928rhpLTzONCU+OCUotQB5ly0byA7iea6o1x
	 HNllIJDmzkcHtK/Lw7X79x1AClEUs7MpTEyvKs5PG7vricnUtv+WMEBF8tp8R4VWqSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghS67Ma4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54C4606A32F;
	Thu,  3 Dec 2026 03:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghS67Ma4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99F501F00924;
	Thu,  3 Dec 2026 03:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269740;
	bh=ghP8k2DBkYFth0mNNrCvqGnmu5/ZkPmw1BycCW3Qnx8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ghS67Ma4I0J7YYMNXVwzNiyqrCHgPUC09w56DeYN+DGqHwtFpD4D6w1sghwyo67yx
	 1YSflREAtSpoQOiEzaznzyDtwl1fmVrXBYYIs6QxTYrkj96qShtvIrcrSos4BJIIsk
	 4rsInAEjl5/2sYFPcsRtDmXhp33b8EvTLrg8TSm9KAmC8oylM6IjuM7tfqOM2PP6BN
	 rKlLYQ04XUMf82E47ZDaN7B2ILkg+tiPK/LjjLH2H/SVz0iiVgQhVvfFoUEXK65eCj
	 fdKPEDjG1FjtWE7Pejy0A+tAecy3zF4oj711zjGPR8j6DhFhDjQzKnED8OeteDK58j
	 6YKUjYVfTX4Ng==
From: Bjorn Andersson <andersson@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s: Fix touchscreen power on
Date: Wed,  2 Dec 2026 21:48:28 -0600
Message-ID: <179626972569.564856.9778844929942854725.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261118162343.16197-1-johannes.goede@oss.qualcomm.com>
References: <20261118162343.16197-1-johannes.goede@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Wed, 18 Nov 2026 17:23:43 +0100, Hans de Goede wrote:
> When the i2c-hid driver is builtin the touchscreen on the ThinkPad T14s
> fails to probe at boot. When the driver is builtin the touchscreen gets
> probed immediately after being taken out of reset. At this point
> the touchscreen is not ready to talk on the I2C bus yet, causing
> the probe to fail.
> 
> The touchscreen on this laptop needs a delay of 200ms (taken from ACPI
> power-sequences) before it will accept I2C transfers.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s: Fix touchscreen power on
      commit: 89367cea4a34eccee6dc99b4a9ac73b5614ddb3e

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
