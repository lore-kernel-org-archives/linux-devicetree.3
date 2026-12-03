Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267061;
	b=MBKQORHuMC9kTeu51u+1r5gjkVztP5t/Yk5clf9XZ0aHQ4doJRTrDFCMqhG/VCcocf+J
	 ZVDQ+XZ5XHZXfbuCcWDrR9ybc4YTv1WllTYM1eN4gVm3FoO5gATS9de1oddLnLqe0Ed7d
	 Y9aFcVYVGQrb2NE3aaZ1why3l0mcRJsW3uSQcmEQbCkjmUo7LzV58O5+edC/ZdXiynkiW
	 7Q+MwALAWOFkd4cCdjk4dg9oXp7Zh2bYsR3+Au+X8RQRP00UU2SilmIeM7TJFFjqWdVt3
	 t+Ty52MxTTIGBSVmoBOkhTjYsDbj5zB2QkRDahS5ZoTemqHRjvENqdC5/r38g4/q9Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267061;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ruE2NvdUc+GyGZQgNBL7giaVpzBhj1zeVD5SoEo3uxw=;
	b=wrktZ0KIwenm3yMcnGCfcGF/J7v3kiP/N/Ugm3Rg6N0NrM9huKWA4EBw1ggRvGJJuvmb
	 p/D+Qej78lLeImOnvGyr9joWdjem/3SN76EGoiYUe+nnisGzXh4/UkxCohw1/7YdSnXt/
	 ro6KTY7h+EDgp2uN7a0BaIllHbvDvW5Zc9MCFNRJ08aSMfeXy0cclfnXvw7bDy5xty5vr
	 wyR9KGm/iuDMapZP6qP4gtP36CNw1AY98qqldnSy07WrMOZ+HzzB5K1cHzkvXXf+36/kE
	 qOAbGVJloMDH6ogg/pa36bDgjNOytmj5rhbjja/KcZJMeD3FtViGmv+iJAHsLUaZu3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Juc/uAi6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EDDB606A336;
	Thu,  3 Dec 2026 03:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Juc/uAi6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F18DB1F00899;
	Thu,  3 Dec 2026 03:04:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267060;
	bh=ruE2NvdUc+GyGZQgNBL7giaVpzBhj1zeVD5SoEo3uxw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Juc/uAi60iFtKbA0fcFfEQujZzlMl2QOe945HeF/txEvGkmyPVBsy2IG7ReRFDR83
	 kLjQ0WC26xOwdhsoR+WeOMrx1RtDUbrXlE/e+cG2c7da/Z/bp+bE3a8wv2HZ10n8QW
	 OqxU9zh2Fkt04u+wbLw93HBFUPz8IS7bC1tmRhjey8cY80LI7VNRNXvDlB0T2iuhdA
	 Y87g/kRvAfzLPXV9TPdAmd+k/GaVe87p4wCzI/5BSGIRzE7/Dq/k03AKgsVgcTFmRh
	 IQ0+wN4j2FoMNjBbXBG/ThJcC5Vybrg856aZH8gvxf5lYhoLHXyel/AyGyo8MCyCFe
	 sf3W1ngA7pqGA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Qiang Yu <qiang.yu@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3] arm64: dts: qcom: glymur-qcb: Add PCIe3a support
Date: Wed,  2 Dec 2026 21:03:47 -0600
Message-ID: <179626702991.392760.10149373061057381249.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202-glymur_qcb_pcie3a_1202-v3-1-df47f4fee7d2@oss.qualcomm.com>
References: <20261202-glymur_qcb_pcie3a_1202-v3-1-df47f4fee7d2@oss.qualcomm.com>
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


On Wed, 02 Dec 2026 00:56:07 -0800, Qiang Yu wrote:
> Add support for the PCIe3a x8 slot on the Glymur QCB board, wiring up its
> regulators, pinctrl states, and PHY/port power supplies.

Applied, thanks!

[1/1] arm64: dts: qcom: glymur-qcb: Add PCIe3a support
      commit: 552cdd45015428292785389c13e0934d6991f076

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
