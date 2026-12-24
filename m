Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083576;
	b=1r+7R5R0rrqpeBB4udobcKCbF5oCAnxKucT6ZqsnOVscL4+rJIbu+zTK/OUrGgdsL154
	 bqWWzXf3TQa+cwhjjHeoO33ddMxr/Z3BRvpnLraxhFsP1C2+lKWbe/xM0VWbjNDTesnHu
	 nhMo2u1O4UN+nrIEG/dzJ4y6dtUOFXvJYAPPlB0o+rXtsRRqCwLZlukO6XLDvYBf73LIC
	 jjP1HSj2BKskwvzQ9Uzy5rsf4QCeM4Y9F+dS/Ci0mLaxgJ7EFCfZbWcn8oCVJeHhH4NhS
	 oFgK2l/sepx2h4liFktTlKNlMUvFMWQ7g5VzzZnUXSBU87bV59HmY2kSVHV09pcX8dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083576;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nOV8YfeFdg/4BXnEU0eKme/oEEgR+Tp7ichbjFx40ag=;
	b=arDgex27m0dLWIX/vFNwR4NiMSTZ3LHTBaH6bsOjT3axg9h+GwgyI8zDxeCPDglB6z/c
	 dAcW++PsAsVLy1DETBfLaqvIkBpIgkIR8Peir0E1hO+eSrVmqA2v4MCOGlTtB5iJG/uCn
	 F3350vqz8Db8nOCopKCj9uA/9Vna8pjO4KDJWkQp1qdjsWXwUdGmAYC9t3BzOkRsGPDoI
	 jWgxvrs24J06LVD0e66hMzHy6PD0fndM9hEDc/5Sj8o4gqAw51jzPYdfP4tcfpy3Bla80
	 l3BCNbJhfVoOhWJLMR3VAsz3MvI9KP55NcqG/+CMVQBzc2pt8QKl4HkaNEWhQh/KCGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eBGxid/L";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD800606A31A;
	Thu, 24 Dec 2026 03:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBGxid/L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29A971F000D9;
	Thu, 24 Dec 2026 03:39:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083576;
	bh=nOV8YfeFdg/4BXnEU0eKme/oEEgR+Tp7ichbjFx40ag=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eBGxid/LfkMyohEyfdNN+w+00y84LLlCwNfm7FW9XnzBhP1IlK45JsTtqUyjnwdWZ
	 vsoxBMqr8a9YTRvzKOHJhGH22S4N+00NZBtFBVEPsXkODhufxfRaDPam4oDiyfMPVL
	 csZrj7nDto7DGF1ZFITtBfxBbfn7TUD2IqIVrcTqVrjhSFewwUCbxGnM+BunFSvyEp
	 0hReZPoNlJAXZJAmfiwmuZJOviM7HMb/y21WoQ4+gui6w5QqrImBkQCH7p4m7oSo+D
	 Kj1fBLyqRAszE9dPEzKQVZ6WU5dZT+v50S6i/fc5a0Fw9YGX363/W+R88O5Nue+UId
	 p8xsJzynaj40A==
Message-ID: <sashiko-outbox-286825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: drop the second PM8010 where it
 is absent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-rb5gen2-absent-pmics-v1-2-70304eb7c0dd@oss.qualcomm.com>
References: <20261224-rb5gen2-absent-pmics-v1-0-70304eb7c0dd@oss.qualcomm.com>
 <20261224-rb5gen2-absent-pmics-v1-2-70304eb7c0dd@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 03:39:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: stable-tagged fix bundles 15-file pm8010.dtsi
  split
--

commit cd80a67a33bd9bb1818e2c8f88b607f1d20d4df1
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

> arm64: dts: qcom: drop the second PM8010 where it is absent
>
> pm8010.dtsi describes two PM8010 PMICs, but neither the RB5 Gen 2 nor
> the Xiaomi 13 Ultra has the second one (SPMI SID 0xd, RPMh PMIC "n").
> The Xiaomi disables it and deletes its thermal zone. The RB5 Gen 2
> keeps it: every SPMI transaction to it fails, pmic@d and its GPIO and
> temperature alarm don't probe, and the RPMh regulator driver finds no
> resources for its LDOs.
>
> Split pm8010.dtsi into one file per PMIC, as is done for PMR735D, and
> let both boards include only the first one. Drop the regulators of the
> second PMIC from the RB5 Gen 2 too. The other users include both files
> and their DTBs don't change.
>
> Fixes: 33cae252054a ("arm64: dts: qcom: qcs8550: add QCS8550 RB5Gen2 boar=
d support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[Severity: Low]
Should this be split into a minimal RB5 Gen 2 fix for stable and a separate
mainline-only cleanup for splitting pm8010.dtsi?

With Fixes: 33cae252054a ("arm64: dts: qcom: qcs8550: add QCS8550 RB5Gen2
board support") and Cc: stable@vger.kernel.org, this targets v7.3.y and
v7.4.y, where cherry-picking will conflict because sm8550-xiaomi-ishtar.dts
was only added in d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra").

Backporting this commit would also rename and delete pm8010.dtsi across
unrelated boards on stable branches.  Splitting out a self-contained stable
fix in qcs8550-rb5gen2.dts (dropping regulators-7, disabling &pm8010_n, and
deleting pm8010-n-thermal) from the pm8010.dtsi split avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-rb5gen2-ab=
sent-pmics-v1-0-70304eb7c0dd@oss.qualcomm.com?part=3D2
