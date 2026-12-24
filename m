Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798098604;
	b=4R4BOYrz07Yffcd1mNMJV6WeGs+sip35jujsriQhNOn02UTwXlR4cN/EciXFY/RBkiN9
	 stJOrmKwKGEEraqTpaWWejIWwmrajiatcY2vo5PhdGXIIaDVmh95U8k/LhmKcLrHX7Tvy
	 OgkVVLbLrKzmi7MIylPn9X1zBaBXJtq40oahIC7wY4lD8eJfQH3jN1DL3arGgEb55lvDm
	 iD6t0CiRxFmxNpv8oEQDgKoRBdH7s6Lk/vlsYmQMykRtNYtb8eODyOBqgxl8ozdFtvqgU
	 G78W8ywxr0ftebQppbx3FANqKCSXw5qJkrxeinbAv0HrGrThMT1FCE3G9z+S6T+MQSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098604;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V7Z6QlVPINnvxXUA0zXz30XCz8M1aIyzIuVkaPB46xk=;
	b=bV8TdNL1jI/+ruyPKw3v+Iqijonsn5CkX2pC7DcOfvr0J313qXxfZX+WImQIyV4XOhff
	 IxJPgNKNyxLKclr9sdqoLblZfmRAYDPHvqhQ2/SvN0b47OEVY8x5H07L1iXtuSGme00oj
	 UN4IdCjJBi7BnRyG88Z+oLISFKZIiJL+HgMXLQHxouGPktFq3WrsoWajNr5WrBLLslqyy
	 qwPIjSfukxMrRMhgxHWmNpBB5aPoqGM+m3YTlH4RJ6+ptT5JCBXMt4Y5cRNgbIJ9JK8mS
	 WHMhsWR4RWIA2vy/7fiNZ+Xdj1rzLSEyNYXmBPsa/pJ7ZvM2voiOm3IDunCL7OhEk3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2+aGDeE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0026606A31F;
	Thu, 24 Dec 2026 07:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2+aGDeE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798098603;
	b=QJd5AMcxm3kGDnukXpbXEr4JZjb2fo+uyVyEqlskP3z/IXKE5RQjlEJAe0lX/c9U+jlV
	 z+8nlYm8FUWXMmsmpEE+cGdix28hvqLIJFjFYx8v2lzC172p5TAVVXOm7THqjQBPmDvoh
	 rZCWQOehvTkOp+5JNVeUM7i0O4MynRme7TifPHaKIhSE83axpR4ygGNjUPVe3uICjsSog
	 fZW9B+Is8EI9jtz6Bt44tAMCMVFZ43Fqxvzy3ZlGvEJAWR13Ia9v6m1RD6luoO/ciVSOZ
	 dajVSLwIKQAFdrj4/Y36AGaDpsZLxsUxIUV60N75mMLYDC6HOAwUd3AH7cZmjF51Yvw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098603;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V7Z6QlVPINnvxXUA0zXz30XCz8M1aIyzIuVkaPB46xk=;
	b=iwLnrm/01C1IHHpP4bdfKxs6G/FPToEzluIHNjnMZSNOS9xxuMagJ8RXImo4o/9FVzm6
	 YggsMXLOCqJbwVVKhW5udOb+Aj3irCijJ79DVCwOpNlR1LS97w+fBUHxNt9SICrmrjW29
	 /5M+pxTa3pBPszkpsLmzVGgm6r3fFhfgM8G8RQCvZRPfsUK1k2mKub/6mlyTNUfCD3CXg
	 TvLEuYHDZ5Jg53ZbgrKDxBE2heLawirSxVG6uQar2ebEz2IesSI6lPdYlpVgM/nP+3FnB
	 FVUGHZE8OXksXXZnZbRBdp3NGXXFBnGD/NXq9kajLjAMTehQiGR9ibE6hBaWQrjTSFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0E1531F000D9;
	Thu, 24 Dec 2026 07:50:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798098603;
	bh=V7Z6QlVPINnvxXUA0zXz30XCz8M1aIyzIuVkaPB46xk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=A2+aGDeEDW4VwmsT0sesrTZlkT4918yfdlqJeM7duY33bWx1CIr86k7yZpUXLZSI9
	 YWx15bsGunLxunmPpJwr7sK2T3yBTE93wlUx2OT/3Ur9arjpsgqOfXgTI62ShQ/tVF
	 6XpjUoqzMyCHkV9ohxt2rS7RlJS9U1+vdYbIzn7L7QqohV1sFVJzWwSJNZ1WysxgCP
	 QFSphhuqR7SZkt6cUpa3W6aeaFJGBufbicfM9V/O/EZCXXRAmVgpSf+DQ9Vwy3HZv3
	 a3yj2nW8zPHsRwjyl4xB02/DRR8r3ERsc7EFsVoaNvpA/72VplG0+iQxwkjWKsu+wO
	 Gp4lNfvhTJ0oA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5BC0F573DC;
	Thu, 24 Dec 2026 07:50:02 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Date: Thu, 24 Dec 2026 01:49:54 -0600
Subject: [PATCH] arm64: dts: qcom: qcs8550-ayntec-thor: Swap speaker
 channels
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
Message-Id: <20261224-thor-swap-speakers-v1-1-5c452a028868@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrCQAwF0KuEv26gM40W5yriYqipDUI7JKJC6
 d0F3wHejlA3DRTa4fq2sG1FodQRpqWuD2W7oxByn88pZ+HXsjnHpzaOpvWpHiyDzCJjP15OCR2
 huc72/afX23H8ADy9m1tkAAAA
X-Change-ID: 20261224-thor-swap-speakers-434f44707951
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Teguh Sobirin <teguh@sobir.in>, 
 Aaron Kling <webgeek1234@gmail.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798098601; l=1380;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=/iipPZFl95QmCDCLJXt42ONCM3WXlnsytMIZuQvJowc=;
 b=ygoNYZ/e8ZxbjlqF07UUtA2hwrI4uU1PsgKuMx6FYhzIDu7nIbihNkCMXeja8LiTizv6m/C9O
 nGu8XuPHaaWByivRBTF/tB7QKLWqjSIYBAaPfbuHq1dm7HfwIZvPgbH
X-Developer-Key: i=webgeek1234@gmail.com; a=ed25519;
 pk=TQwd6q26txw7bkK7B8qtI/kcAohZc7bHHGSD7domdrU=
X-Endpoint-Received: by B4 Relay for webgeek1234@gmail.com/20250217 with
 auth_id=342
X-Original-From: Aaron Kling <webgeek1234@gmail.com>
Reply-To: webgeek1234@gmail.com
Content-Transfer-Encoding: 7bit

From: Aaron Kling <webgeek1234@gmail.com>

The Thor has speakers wired backwards compared to the other related
devices.

Fixes: ac99695769ba ("arm64: dts: qcom: Add AYN Thor")
Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
---
This was not noticed during testing for the initial submission. But once
speaker tests were done, it was observed that the speakers were mapped
backwards. This is the case only on the AYN Thor. The other relevant AYN
and Retroid Pocket devices are all correct as-is.
---
 arch/arm64/boot/dts/qcom/qcs8550-ayntec-thor.dts | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-thor.dts b/arch/arm64/boot/dts/qcom/qcs8550-ayntec-thor.dts
index 7683911914be3..facced565e48d 100644
--- a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-thor.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8550-ayntec-thor.dts
@@ -234,10 +234,16 @@ &remoteproc_adsp {
 
 &spk_amp_l {
 	firmware-name = "qcom/sm8550/ayntec/thor/aw883xx_acf.bin";
+	sound-name-prefix = "Amplifier R";
+
+	awinic,audio-channel = <1>;
 };
 
 &spk_amp_r {
 	firmware-name = "qcom/sm8550/ayntec/thor/aw883xx_acf.bin";
+	sound-name-prefix = "Amplifier L";
+
+	awinic,audio-channel = <0>;
 };
 
 &tlmm {

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-thor-swap-speakers-434f44707951

Best regards,
-- 
Aaron Kling <webgeek1234@gmail.com>


