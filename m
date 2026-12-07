Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685556;
	b=LU9C/Y5dWBFiLlosyBHtdHcoe+af9/sB80H4LPYexPGrg/Xq5Nbw63dk6nx8LzkCXAhr
	 RerlKXDrHGrbWlyPqUPM3g1BP/mMNomMdjtvjRKu/y1hx4ZWJJX4TuzxwKRxRtNhbunLB
	 HphMeZZRtVh2jF1km+DopJFD8JM2MDUFpl365DmAR9Xh07dVPsOh52KA4EfpY8HHAZcLp
	 sHQlHcc3lukk8FV3FlTaVBNuyK8Zm9cJHgDGT/HbF6/ippi/gJVxhPAWLjY87s86QRUva
	 iW0nBay8YsgitTHpIGjtTJVRxhrXK/ll7tCDLu8yj7quVeXpG6xl0w8hQ2Fhy+13TNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685556;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NDNLrBbTACMjjRz+kwJ4cDo3LuyRZwhHzW1lD1mqzlk=;
	b=gugGT2hW/kbxpg+T9iE5u+8tL/6F/n5sq+mv+eaxisht6qUxmh3TjwCNz1QnCukcumDm
	 0ca3V0ZfpILuIzGeRonuQfHvlQlq8/v7+FlecjqFKYme9K1LS9ixnrpcrFymG6fvXelGl
	 /ZNPQyflM+IxmNu3ZXYeoVbwGsdjA+nAhq02wx/chwnCjbSZ2M2Z+QRjdsJvnN/fY3q58
	 LOXTpOqMmJs96DxwEhhc+ghbey/oN6GIFvA6yKhgIpXuTa9gd9p7vK/U15/SECsJudq3o
	 nqUJv3vPkhXULl64OYacG+GIEpS/h6kUEwCpK63n2kmDbvjtJpDd0slvtyQnpkhLV/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZPqCCbW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7099E60A261A;
	Mon,  7 Dec 2026 23:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZPqCCbW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DBCD1F00A21;
	Mon,  7 Dec 2026 23:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685556;
	bh=NDNLrBbTACMjjRz+kwJ4cDo3LuyRZwhHzW1lD1mqzlk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hZPqCCbW+36UI1zUMWt4kAaYfoxf8DNH9AAo18pr136i5n3VWBmtLGqROWvA4Gu0D
	 T7UZ6L3k3y/Od+HPdHXVwseb0EgCDsR77AS0g3OXJMjHxrHw7pNKrYDUeVDTWqGvaL
	 8jTPVC1ioVJBvSeiy1/UJAULOsGXbM+/wdCOElT7o0c7eV89tAecQWkvHDoB280cvi
	 MkSnzOJkbdHnfOwCS+U0+tfzgZgaX0e3q9s08LXFqirE5RcElGqgPdKQ4EU668PtPD
	 iTgnGzofWeWwNOfQDtmW9vnTlFPCTFlyZhkNRgxWGRKNNE5RijS8hqb8durfZ8GAHa
	 6fMwSLnqrBOFQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] Describe the PCIe M.2 connectors on the Lenovo ThinkPad T14s
Date: Mon,  7 Dec 2026 17:18:49 -0600
Message-ID: <179668553320.339392.9995920281718126507.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
References: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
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


On Mon, 07 Dec 2026 20:08:20 +0530, Manivannan Sadhasivam wrote:
> This series describes the two PCIe M.2 connectors present on the Lenovo
> ThinkPad T14s (X1E78100).
> 
> The first patch adds the M.2 Mechanical Key M connector used to connect the
> NVMe SSD over PCIe 6a. The second patch adds the soldered down M.2 1620 LGA
> connector used for the WCN WiFi/BT module over PCIe 4. Even though the 1620
> LGA form factor is not defined in the M.2 spec, it closely resembles the Key E
> connector by supporting both WiFi and BT interfaces, so it falls back to the
> Key E compatible.
> 
> [...]

Applied, thanks!

[1/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s: Describe the PCIe M.2 Key M connector
      commit: f2332dd0cb60d7cfb9bdb9f0e8dc5ac3bf2f54cf
[2/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s: Describe PCIe M.2 1620 LGA connector
      commit: 01cf0bc93cffcaa7c39f01220f25ee1c389c3ccb

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
