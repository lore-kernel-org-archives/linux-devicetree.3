Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798147455;
	b=EIdmd/tqjcTOT7jEMAmUEvCtTRD/XGxRYXKH3+xv5/dnNhswzaPkmBVjbIpDjv+PysrZ
	 sc6vjAsPYxJj3cDiLjbClORZJ4CmSzov0MC0B2cEnYCfG7u4SLdh68YuAjR2PmdHbCfuV
	 nCn/Y71ViruU3tFfDMBiFJ0TMBJCMjcRic/1fAtOMZNn5jSFaZCxc0zo0v8PisARJm4QF
	 bjVHwp6VjcnAoku+dqJlH8LUm23xOVWJNcfsGVtcYfO7uWl6VU/aHwQm/oJlX5+JbAhoi
	 ZZkaHLfHCxPuNe8VKLvSjfQTOKW1y7woQz0JPMVG125eu6p7VLH7XOjkinyj9RY/5Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798147455;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Vi44l9GY6TSHPjmzVaC9L2LHs72/Yg0kQUsprJHnOlQ=;
	b=WNg2oI6BU2JsOcjbBkDglGeVQLLmrnm3wOXHxBMxJOwrnMVUiks4G7WfghB7Ciy7cufp
	 fWZxcCXKUd1j4ck3ad8JjAFgDDOwFFf612xQgl1vFSrZLkMociylM4LyyS0cHo+CvUhif
	 +q4yBt7P1jK2yIDGykeMMPz5tuhvTvlE9w8exvikixUrjlPg34Xk3/qGcpWoKOf3JATsq
	 Lw+rN4cIvF5GJGy7JAOJyXqM8kzrx82JJYGjox/EeVkVIGVVCKtT2cpIDrnxheexm6icy
	 T9sHnzmlUYL+4hzzI6Vr/UrJK8KPeNJ/bRjT3CTegjC8ukEsoez2Dgedtd1mGdrHwjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eqvJc/iR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2ADB606A6A1;
	Thu, 24 Dec 2026 21:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqvJc/iR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798147455;
	b=J9J9BqLrk8WiBHcsYWkB0/RdQaQghqVU71UO19m3avmh2w8LdSaaJiCs5j4QVOYjkOK4
	 ll/OkWoQz1WONzHMxwNRVckwhjuKXtWEF3K+HHdnr5vtoywlF7Tx2K89+NrEeRhYhhiUn
	 8F+bjCK3JIDHyDDYxIeFQE/q6zqlh149i669gB9sNfL0paacRcYRWEYejcXoj5elrHuKw
	 mSOuTqxXBwsyzks1l8vkXhjDuZ04+UwhjdIxg3Tf874nzMNV97iQFFDe8/Djh3AULjRjv
	 SN0fQeMi/6i+lqAjo/tlbg3us3Mi64uKC8Mrq5mdZ4utRgu/hxN7UO5NYKbWbGdW6Uw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798147455;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Vi44l9GY6TSHPjmzVaC9L2LHs72/Yg0kQUsprJHnOlQ=;
	b=vrkoKrZdrBoJBNZt42cbiEwqSrKZWP6VpYF+lBVV5wdBoHOjk/N+qfPQMg0I4I0g8Hp6
	 Ffbf7g/TqCJTX8TK2gemqBCEqA7fjg4GqucGHsPK95d0WyT1VNpYUu22H6u4JxbIUSZuj
	 mbBpughYH5bg2bwFAfPoYx7zol9XUlAlPyTVRwqSO4d56cZFz+qQSa7kNQBI6eaM8MOpk
	 fMICMicJvCnp0NcHev13HcUnRtG84O0qoMLVNp5lwCNMKOzzDqC7R0l4UNsiI3K8dr50d
	 ny1fb6cAVoByGrKuTkteyVTnUHrtvW9q1+OQCsvFEDDM8sVSJ4n85Xc8Yd5YlVXL+eg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 18FB11F000DA;
	Thu, 24 Dec 2026 21:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798147455;
	bh=Vi44l9GY6TSHPjmzVaC9L2LHs72/Yg0kQUsprJHnOlQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=eqvJc/iRrgYkmUhMOD9ZyG+zhZpI89HVttq+hTVMq65sTwicsV2JYUAOk3Rtjitd6
	 sTE7i6nKHwTPHXVUfwwlz3TuGLAdYbDIYdenbwluMX2bm5C6n6F2nXsZBS2x3LjhRV
	 cLHXvYYqEnbKyT4k5+te+4n2d6dQyM/DNQWsXSydKb4B4MPFnscp0LLt9qbSqMPj2+
	 bNE7w5ZzyTGwQArox3dfSmJS7ahEpkr4RUBYLK5NPqx6xbPHv36tnI5INFKnJEB6oU
	 /unrB7G57nXV50nr2hjtA1h7OcuG9MxxDx4XgKSo9lQZuxYvxc10xRYl8ITHMr+L/l
	 j41eHrLahgeWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 89278576A7;
	Thu, 24 Dec 2026 21:24:14 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Subject: [PATCH 0/2] arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable
 display
Date: Thu, 24 Dec 2026 22:24:10 +0100
Message-Id: <20261224-gts9wifi-enable-display-v1-0-59c9ce2acecd@dxdmail.cc>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3M3QpAQBBA4VfRXJtibMSryMVagykt7chP8u42l
 9/FOQ8oB2GFJnkg8CEqq4/I0wTcbP3EKEM0UEZlTmRw2rU+ZRRkb/uFcRDdFntjkZnKUVWbgh3
 Eegs8yvWf2+59P12NsYtpAAAA
X-Change-ID: 20261224-gts9wifi-enable-display-3047c27943ec
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Nizat Mikayilli <nacht@dxdmail.cc>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798147453; l=906;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=YxmES0vL9wkcprDtgbllJ1jv4m3tS9k5ibdOn6Lyq1U=;
 b=X2QzH7ToYyO/EcBqbY0xlA0/TWuUuMC6fRlf0DRjmX73+hJsLqqTjM9DA/BTuuWSv7lyoEp0h
 zC+Gi5SdUxSB60VGtetGwL25z8M+A0ybayfWw46jTe5metXGvT9ZbEo
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc

This enables the display of the Samsung Galaxy Tab S9 Wi-Fi. Patch 1 is
for drm-misc and patch 2 for the qcom tree. Without patch 1, dtbs_check
warns about the missing vddio-supply in patch 2. The panel binding and
driver are already in Linus' tree.

Tested on the tablet, including suspend and resume.

Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
Nizat Mikayilli (2):
      dt-bindings: display: panel: anapass,ana38407: Make vddio-supply optional
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable display

 .../bindings/display/panel/anapass,ana38407.yaml   |  2 -
 .../boot/dts/qcom/sm8550-samsung-gts9wifi.dts      | 68 ++++++++++++++++++++--
 2 files changed, 63 insertions(+), 7 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-gts9wifi-enable-display-3047c27943ec

Best regards,
-- 
Nizat Mikayilli <nacht@dxdmail.cc>


