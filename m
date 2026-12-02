Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249173;
	b=GnPCjcFx7mOTLPX/RWIg7hkWsTjVDrDzYFRCCLsO3/sC2V8bOZSdwFfBl6HY7TCuqOxc
	 8Xi7dpGmx/5ykZLBV8TLkYb94K4Zn9fTmjxVCDS0bXbEXhPBjnyyeO2ulwIypcj0sGH7P
	 i5sagDzQzYorPZ7OySIg0JsDd83B/F774noI770QBYGBgbaJxUkmFlxcpkfCjXhh+mEMX
	 sudM1Ewoc8IfvRsyNLoRjK2zo5DH7/tlUwDkf7Sc+GNwA4elGpiZ+EgjtOU1Frpg1/Skm
	 ED6yOcw+aZStWpbV583KU06zF2ckKx/E/Z06Cuws5n6LKAOFKB6l70DQB4ktOSR7Xhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249173;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qMFLZHu50sZ8MomrNlZCf9waZ+w76+ceHxCkgWeR+0o=;
	b=swx7w410vOwrslP3uRwPMm0TEGVQjTZiW7CUO/VtklCT4WlNI6WZnnwZwZK1UK+Rb8IA
	 rSXJ7Ts8f/8Gy10VW7I6NuONDozJwDIwodE2vYtx2cpLZUscHdx/HOveTwTTlMEXGAQ+t
	 kma8E8e8C/KFFJX/2LkqQ+e5bpGBL7lIaEWfDWk68yKCIHmziNcFPq8WYgLgD46YBbeCc
	 +Wr42ecti43LJe7EDcusZL9IUABEa7v0PhHfp9zSkfOoV2FJmcaEk9+17rdygShY459ik
	 w92aFLpZUyeCymCdmcTu0OZ09ZGzeem54h2qzh/8Q4iTo+fyg9JGUBRPezSheTsW0Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PT9E9vpo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15790606A322;
	Wed,  2 Dec 2026 22:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PT9E9vpo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D9221F00893;
	Wed,  2 Dec 2026 22:06:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796249172;
	bh=qMFLZHu50sZ8MomrNlZCf9waZ+w76+ceHxCkgWeR+0o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PT9E9vpogdizkuGfBFNoRRqVY/xDivnuOUc5Lgo2Y88RrqObktWUzjGmHHT5lTnPI
	 +3iBR2kcLbCvGvxIJfRQAiw+yD21Cx8J5YBvfAsq5BFCp/WzrKeUlBAdd9GZcVKVoO
	 sQDFHLqVfD9OralV+q+VnQhMyyoOYObUUvV9s6CT7tl5pRTlxmVsFm0s0SZ8fmkdID
	 kmjYPIVlMJzIzEnCOxS04T8K22Z0L17O3PByNX5ISJYzNyWUIOT2jCkEfje4u97W6G
	 bcM2a5pz/9yuxPyXENBT/EjpuptoIzbXD5QqlCXqTZ7Yq4sBS+0krFUIgkcpag8X71
	 X+t59XPS8iJiQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Nickolay Goppen <setotau@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Gianluca Boiano <morf3089@gmail.com>
Subject: Re: (subset) [PATCH 0/2] qcom: scm: fix cp_adsp_shared vmid and assignment on sdm660
Date: Wed,  2 Dec 2026 16:05:56 -0600
Message-ID: <179624915608.215017.18025320710711852802.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261124-qcom-adsp-shared-vmid-fixes-v1-0-f1a808dc41a5@mainlining.org>
References: <20261124-qcom-adsp-shared-vmid-fixes-v1-0-f1a808dc41a5@mainlining.org>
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


On Tue, 24 Nov 2026 19:52:36 +0300, Nickolay Goppen wrote:
> In previous commit adding CP_ADSP_SHARED vmid the mistake has been made
> in interpretation of vmid value, downstream sets it in decimal, but
> upstream sets it in hex, so fix this mistake by changing vmid value.
> Also fix vmid assignment on sdm660 adsp.

Applied, thanks!

[1/2] dt-bindings: firmware: qcom: scm: fix CP_ADSP_SHARED VMID value
      commit: 0178a07a2cd2ad163418287cf7cf3030535ae4b9
[2/2] arm64: dts: qcom: sdm630: fix ADSP FastRPC heap assignment
      commit: 512cda41bf1d3d46842e4e709c34a6b2918d945e

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
