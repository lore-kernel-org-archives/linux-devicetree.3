Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896386;
	b=RKZLVRIqK3/zQQpR+73+cGMGiNAYIGMmGfbnZEYy3sa4oXVFm7+5SXupSARE+OEBXSfD
	 HtDQSn7FuElzjC7aQUFJsHzmgS5Wy7j6VfTRg2CPHAts2fZ38CYcthjDyIoKvScPNtq40
	 xbE9yUtKLO8vHIXTRmRZfCSRY8KssD/5sUW23Mg4fe1Avu97WFDuYgMMZPKKBHbEudu7p
	 3IPU2es3vkL68RUeCd4CFZ9xbM5BmeIENEu9ytyn853vTdGwwL3Xn75AK3SbKpgIsIWEA
	 ejq9OE8Olw6aA97yhB2YVcvUVUVNktsHRTrLCjcejKGE4Q2NrbYDAuBQhr3Fq1oJ8IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896386;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h+Wt1WlMUAYg9UN0RXBp5UIXhMv/cxBe2uFuVLAcu2E=;
	b=kLqtsqqtMwLKdG9a8lzQuapZ4w4BwEodSgE1JE79KNVQCClN9rafBHQnz3UDCxpcWR0K
	 WEC5Y8Hn2URk8TEFLK66BXU6Kz+9oGctjUxEh0sex5VMPTEuKLu14QT1cKQ9jLK83Wh0k
	 uK52NiUd9HbLtlTyeEK/+uuh5rWRqc/B2ecxCq+2a5LpYwFDFBzUwzD3+mmX42XtXxDaf
	 QNLqB+j7ozGCd8pcU45GY3hYwvj0c3rmap+UqCx/MOgPKv7WuqLrXA6Zvp7VIbEl4LChB
	 KwfY/D3LfrtPKOz1/7KUymtyzSuUwHybtNuZJKYb6cUCLg5QlC26MevLREULoaByJTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dv0JWASD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 168FC606A31A;
	Thu, 10 Dec 2026 09:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dv0JWASD
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BE9E41F0092B;
	Thu, 10 Dec 2026 09:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896385;
	bh=h+Wt1WlMUAYg9UN0RXBp5UIXhMv/cxBe2uFuVLAcu2E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Dv0JWASDxxTzarwf1B2deL93jWsW6Igq4+qY2GcxFtcvlPioKKLhqBv5cSWrNhoti
	 bMJVTJSYcUw/Hm2Qbud39Ith1x/TBI7H9zbebrpdcATk14NzonERBXqKlR3ZyR6ipv
	 u+u9v7YoiY1PypIiwJHUpm28m3LTLbalF7+nAmfqoOKJmIMDic+slyYy/6GI6d717n
	 Ut3A4Bfx3QOYcsoN44Pxt3cxovoz2CL4D1MwfCFBGRUrzvbAiqZ02r8TjAeBrCW3Wz
	 a9QHWyilSTIKplS2nStWzTGSrAlxSWrQt2o4XKeYewFZ4Jk9E9J/WBLvQd8ArZpfiu
	 d28Ug/bZ5yyvQ==
Date: Thu, 10 Dec 2026 10:53:01 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
	Praveen Talari <praveen.talari@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: firmware: qcom,scm: Document SCM on
 Seca SoC
Message-ID: <3u32hq5gm2fo7dexhyycoiw3cz5z6dcpgeqzvg2ltdmsdzrpnm@63oob6paxsop>
References: <cover.1796846406.git.yadu.mg@oss.qualcomm.com>
 <b3b7c8b6a7200b85e2d321e125833631603eb454.1796846406.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b3b7c8b6a7200b85e2d321e125833631603eb454.1796846406.git.yadu.mg@oss.qualcomm.com>

On Thu, Dec 10, 2026 at 01:30:05AM +0530, Yadu M G wrote:
> Add qcom,scm-seca compatible string for the secure channel manager
> in Qualcomm Seca SoC.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
