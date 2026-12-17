Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524040;
	b=ohneh6bxjIeHvQOaD7DEs3LibGRi+5CoewQMS1Gg6jLyy/PJdCNLaa/kLFwf1xlEHXpq
	 9jK3bgMDdfQxj5PteqIpXYINOuB9++HVGMOOkGB+pX1NUs3eQploTbiKewqb7I3qv4zCt
	 OsZVsUHF5TbWDPZUWfhtU8Cv59hkgzbMvUAEzgUDr95nq2SY10HX0/RlnlxhrF4WJNsWR
	 5O89Wu87pmOAcHgZVVqm+07fq+VzPQe8YN8JecqlPAUUGwea+wey1xmFFn9eI2LuVvaG8
	 rhOUol0EBq8NXkm33mXALfn9qElNqjaSKmTBCoTW+9IuNvCbp4O7aX/qm997+8GF5nQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524040;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ns87NUM8+Yjlw8bjD0Fhb6f6XOd4WmwXiR8TwZGR44A=;
	b=RcYzIuSwAm7SitBJgHD/E9NldstgL7U76mTa38Whum4OhMNaTymBrbny57I2I5eK9n9/
	 CXxw5v/yLRPc2unANLCIw4/cJSE9uUVH1wkaoGxD/ZGfKn4M0XkaEZT5nySto9s5s66YY
	 8K+TSgUp0bzQZwEgDgqC0oHQGPAZZnnMu8CTTWqWd7JL6kEiLPJvVuvGt+nAt+d4PJbdK
	 rPU3+LLG/TyQIXBXvqqtRG2dGM/hPJKBhSNb9seWRKCLZro/9GxdPOQXZNpa3N+P1421Y
	 mHEJLCqZShuKe9Xp2LF2RLYmG+io1nzjs8+ZUT1/qtEj2BSbFEzDiRVMRzTtKrK2FWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQLkvD8l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47609606A682;
	Thu, 17 Dec 2026 16:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQLkvD8l
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797524039;
	b=UzrCfzj5lf4Suaj1OOcAZTP+T8dDPAPJynOlvQi29ncGlZD2XarGJGZv78gy03w965ex
	 zAz29Du4UhS0MzXTUGint/EK4PoggIvGUQPsQEPFim9hqOlSt1JfNsMYiUn5oo5N4oki5
	 mHhPahLqx1c7rjrOSCkd5v3NjfZmZJQ76i2a7j6AkP2e4kouYP5uvCqc9IXzT7Ef12STs
	 Q+smMo6TW75u0uATKnrDaUehqV0ffS8hgCZwG43KKCxaZCdAA2a/9ycq7AR2dQt/dSxsj
	 v9BmJjsqFgR0Azn9I6uMd/fD3x2fwlyx6u23w0E6qygMO/Kiu787vFSSldnzlAeDaZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797524039;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ns87NUM8+Yjlw8bjD0Fhb6f6XOd4WmwXiR8TwZGR44A=;
	b=evS6zJGTPMRTffREX/AkznwY/8jRgjhEjMr2jWl3sz/cqm3PlLvnwbJSyoVZ/VRa3Im3
	 VyPZ2T7XUoPLmxUelG8CDDTHfQ+HP3kmP0Hg9a19ayGJRVM/JHRDcJnYgIDVzAXM3HlgQ
	 Z0dqqkDo/GaXC4gue1Wg5XmLWT2SLBzKfUjUcG8LmdR5IzCIPhYtVG2xjqUYopziI8nKV
	 Ym+Rxveavo8p4FsgWCJsODAi1gTKRT3iH4mcAQVWV79tZREE9zo9qXagL/+iFVh5Kd/a7
	 zKj9T0eI3v32My/eVlO83dgRHv7DG8L3HIH7KBvs6EaedxOux7hPDbUZ8x9FG9OjA8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6B67C1F008B4;
	Thu, 17 Dec 2026 16:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524039;
	bh=ns87NUM8+Yjlw8bjD0Fhb6f6XOd4WmwXiR8TwZGR44A=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kQLkvD8lFd+EBFt4/M1MdtiYzYyoDrCMniQ2Be2+zPKfw+FL04+EvEdDN6QNySNOG
	 ruPTc71OmFNeYJgbP9Wrk3JNqXsLyKrJ1dvOvyMf4GcmV04anEFqvoQAGfKkPXMsk9
	 wqHMo1u4Of7Txr1HgBnN3LKojbGUC/a69lX1NtehiOSeUquZSAjkoYZfOOhT9lHh89
	 6xOS2arW4zItCzzM850PO4lvOAccGQibRW8Ss9udgktXTaOCwslBOA8BZxzqu30YCw
	 Ft83yHNI/G7B1lsvzGrB4PPk2KdcvOhPGSBLgkmBAiIjApDxjA793ojpvFV1r2PGpv
	 nNoagpyEKJjjw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F0E9054DC1;
	Thu, 17 Dec 2026 16:13:58 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Subject: [PATCH 0/2] arm64: dts: qcom: sm8550: fix the L2 cache topology
 and add cache sizes
Date: Thu, 17 Dec 2026 23:13:55 +0700
Message-Id: <20261217-sm8550-cache-v1-0-b658b4ce0dfa@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrBtwIrHVqxQXZhzrFNSSUREkd
 zfW5Vv8f4ByEFaoswMCb6IyTwn4yICGdvqwkS4ZbG5LtPg0Or6cyw21NLCpHHLhKyLrEFLyC9z
 L/t+9m9u6+i/Tcj0gxhMAGkNIcAAAAA==
X-Change-ID: 20261217-sm8550-cache-951e3b9cc251
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>, 
 map220v <map220v300@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797524037; l=689;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=P6BRbhfrDsDzg9r4VpKKbCSnOsphH/hIN5KV1ljcj6s=;
 b=itsKZOlOG5qBYMrHEhlySR+kik4+c9qzbfQIuSWCJwseerY1cuOENwKzAF7MIqt2hoo640rMc
 D84SFj1mIuICk99/CLMQIVTabhsY1Mvrn8IDwkZtMvJxSmDgnw1WLPr
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com

CPU2 is described with its own L2 cache while it shares the one of
CPU1. Fix that, then add the cache sizes, read from CCSIDR_EL1 on an
Ayaneo Pocket DS (QCS8550).

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
Alexandre Hamamdjian (2):
      arm64: dts: qcom: sm8550: fix the L2 cache of CPU2
      arm64: dts: qcom: sm8550: add CPU cache sizes

 arch/arm64/boot/dts/qcom/sm8550.dtsi | 80 ++++++++++++++++++++++++++++++++----
 1 file changed, 73 insertions(+), 7 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-sm8550-cache-951e3b9cc251

Best regards,
--  
Alexandre Hamamdjian <azkali.limited@gmail.com>


