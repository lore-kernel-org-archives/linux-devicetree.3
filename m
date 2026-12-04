Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427432;
	b=w6wrqxPHZLp5imm2RwVc5F4pBuq2CYN+UuvObBANoyeJlgT7lKA4fUIk2oNQI9uYmbJ0
	 lbbdVusM9YRX7wMxM9w84O+g8rNsCRYq1QB5Dt11Rq0kEU4vJrpjOz5Jt+vJtXU24DZtq
	 DoINOlOPgEiQi+gHTwRi+E9WZ7EYpDNAXBaDX9Jkp7ZRAg6ToxnoDBq04UNRfKF2f3Utx
	 RAhzBD3VxJKsBuWvoHo+HwGTdTL+2WyLwIJNrSYKpd6MgxzMbyymGneSfMiAXXNo64EA9
	 Pyqr8tvIjL37aehMlaard6haG2UskarDQG21I/S4wNHL08QOh8JBi9nGeNEhtdIRgAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427432;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oCIMW/od3vxoG/a7Ocs+Dgxnd9zmALOX0H2VfMwQ34w=;
	b=PDuJypqPw4EXZVRdEGfzzdBLuJUHYbL09RkF+unrh8b2HyGKUkzh6klIMTi2ZdXOdBsR
	 RvXIOkkF9YO5vFnhegptxUujXZYDNBki9lUM39fqv1qepb4nmBCdXogMy0AzcLb8d5nLH
	 nszEIkdyYPkenwQ2YeP5pvZgbVvhMRdjDou9SBfB3eko6p9iCGH7HDxLpjI2xnqVw14Lk
	 v9y3nL369Hfnx/4ak4MbaWYeqKa6hGWmyV5o8h1Hhy/Hi86kHcactvk2ko1W50tpbK6Ts
	 a8h1tmIgA6ZeqdWYR44UaNEIk0Y7UHw2uuC3yovxmilGC9KTMjcDHbllijIx9FB23+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=debC8GIB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7EB5606B149;
	Fri,  4 Dec 2026 23:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=debC8GIB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4DC51F00A11;
	Fri,  4 Dec 2026 23:37:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427432;
	bh=oCIMW/od3vxoG/a7Ocs+Dgxnd9zmALOX0H2VfMwQ34w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=debC8GIBgQLBkoQN2Pz2dOs4zxXPUQdXZfx05R+nF0J1YYCWWWXSbZ3JRXXt22rwZ
	 SAPnxVAYrjBx6ckGtBIYq7w6IsykHUk9DNV/qhn2AhjkEByL1xMxkjnBiudfOTzLh+
	 NEJl5eEGaJEAr8ROsM/ipJccimGFfB7hUyN6H2IWgoSkagZtHM026Xjqr4OM/4sY+s
	 XUSy0n6cdr9dJ8YuMC7riFWiuT7VAEe8LlLRNBLCY3KWqE+ZNn4VmLGGJxIzI4N1MX
	 TwIyVvWR8BanhUSXSr4p14KIzAaYy5MUdWrHPuZevjGaq5DPVm+YvEj9NmivWdUPWb
	 U8xSmnT9Vb4tQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Aaron Kling <webgeek1234@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 0/4] arm64: dts: qcom: qcs8550-retroidpocket: Enable displays
Date: Fri,  4 Dec 2026 17:36:30 -0600
Message-ID: <179642739302.1649732.11184487377565705229.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261122-rp-qcs8550-display-v1-0-d513d9819a34@gmail.com>
References: <20261122-rp-qcs8550-display-v1-0-d513d9819a34@gmail.com>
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


On Sun, 22 Nov 2026 15:46:15 -0600, Aaron Kling wrote:
> This first cleans up unused / invalid backlight nodes, then enables the
> panel for each device.

Applied, thanks!

[1/4] arm64: dts: qcom: qcs8550-retroidpocket-nova: Remove pwm backlight
      commit: d9f5592aa3feaf2aac574364706faa40721019be
[2/4] arm64: dts: qcom: qcs8550-retroidpocket-nova: Enable panel
      commit: 14a809d223bd81af8f689f56485079b9070a5a40
[3/4] arm64: dts: qcom: qcs8550-retroidpocket-rp6: Remove pwm backlight
      commit: c8d1b5aedffa0a7faba00b3a339d277420633aaa
[4/4] arm64: dts: qcom: qcs8550-retroidpocket-rp6: Enable panel
      commit: d000ff4b39c08466c3f3e35df9b3d12062aec6ff

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
