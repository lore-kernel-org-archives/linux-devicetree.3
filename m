Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782941;
	b=iW3Kui4TsiKNdhNAZmyAqlEnfq6DUkEykqXHmJ83QVWzqTJP/vsVp+dOnfIRPC9Ynz2m
	 hPpEpsGmyudWagSZrJDNmBsefHGdmK3Z4stY+e7y4e7mYphc1nozbqI74dvoQWc1blqMd
	 7bd+kohgo6uJgw0QdNNtunI6ktjEsYg5XwFFLGYTAGIKq2Cop95/GfaNX6N+9HzjVELd7
	 qudqoj7wwucLTertOBGx+Qp58f098l2eH60IB1uQkUku4lY6T6ewhxTP7zuA+kFh2Xcfp
	 6gbJ5k4V1Fjg9IErZBI+cC5gr64SnErUmI9oHYa6SGcAVyakwCL0k8azv4HTfQQhx/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q8jLSCV4sg4oAyZMvKO/ECmTFRVgJYHcpHMVzRmRAOk=;
	b=ehO2FJ1YpKeBrjDE78TWK6vzQkKSrx31UceAE1jrfkvt0TGuAkvmtWqo/jE6CsynBnt0
	 KAQL3W0qs2kBqvdgeB8vj/vJsYSbNGS6oKTbaJ2xYlDyEHjQr0nkEIzKAz5aLQYvFp8m4
	 7AznnxGHlbqEIWjJnV1Yh5PweCCOcOyr3VdH6GiHSFP270OsRcsd3QmfZxHHKC5a6DJkf
	 5VnAo1hWO1H0WeY33uWndctm4MH5tXsrSGL0ORrvUzslMmFZQZyDERzPyW6SMxIj7QPaO
	 xMqfdW9FCdvVr8XwenfpoMCqMbE7onghopYOPD6f6WylvymptWrMv3FYAMPDx+kj+KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=glkzrTF8;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E357606A332
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 16:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E357606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=glkzrTF8
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efa726c156so48748f8f.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 08:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797782939; x=1798387739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8jLSCV4sg4oAyZMvKO/ECmTFRVgJYHcpHMVzRmRAOk=;
        b=glkzrTF8hQjHRf8Z0wNOGC+oudgS/9rSH+VgaZbMFdgaJrEh+TNOhRvWlKJhJ7ggn9
         tBkBwRN7En9fd7Cr4VQKwyOraUhoYwbiHe7cvy0KoiZbZmRTaXWdTTHU6BNKVzbnKR1l
         sFdX7ypzrJYLBFlHU6sEoqMyRNw++ZIfJOfr+cfpO2kzMrJKQL/qgGQ5j6Heq8ZbCTKV
         x2ue0HI0AcZs2JEgydD3Wt/v7LkC2bINw2WuVUIY0Iu0ESD6/0qO+y0rwJhaP5pqO4YK
         bDuuit1Di/Wb63/+vFKPiOfeZLQeP6WzT68WmH4d9XTT+LU+gdXkxK44zQ1m7AvbJUJ1
         uMNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782939; x=1798387739;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q8jLSCV4sg4oAyZMvKO/ECmTFRVgJYHcpHMVzRmRAOk=;
        b=cipJSR/UOyaRQU4ARJU33ISzYb02/frKOZp3kNMEPnWykjFFr8qslrsJHFAOs+p1h+
         EB+Jt+3x8QJiQ33tNKeIV1pjqio0oNVn4VSGw+7y7QGWSuGa6Ewm3Eu7vXaNXkA2T1Rm
         3n8+ehDLhmK3NCWljQoJsVDe4+0uL6DBNKJW8E9grh4WpJOHBuJRkGRm2bGw1ecwrBgg
         fVoS91W6bY5BPCpEtVJswnJ0Yese6PWmqHc/h0AhcB0f2MTFQlI7d+7fAtvnHjlq+KTH
         +GkT9s1hC1+7p3Yqs2nXHNjWtqjd6y0SLLbGqVcCCM5i+SBclZHf0nrlMxLcSekRpWTP
         RsJA==
X-Forwarded-Encrypted: i=1; AL+hErFwi0CnXVi1SJZ/BlhIE5P7NeXlfsfCiklpj8nMYlrAoj9Pxz4/XPzvwZ4Z3w4qE0dPR105YoPp6Bdd@vger.kernel.org
X-Gm-Message-State: AB4q+uEoXt0K4AXnmrXTXupPNXdSj7KGJzjhNSxi4g7Ga+x2f7whI6d+
	TvSL/T89bEmRnxjp5rxcN84kTSMZGEMCsULoh8U/mfUrVW0ABSQZfPtL
X-Gm-Gg: AZFdTZfIyhk6msjmQS4MNJjOWSw+XxrIWLlqDEczUIdytdRkpEJeOA1WGzHeONUUyhL
	mk/AKT9X6BiT/KS4OkcfqfoN6Vdt0vD6BWj3sxOrLeRMajJjmk+eyFiE6IdW3MeGxyyEg17mdgw
	hFXP2UFkEeyV9LqsxogJVyC5WiuhqWK0+mvVJE/RIIGXCxbfVvOUbq3k1efnXydWf9UDoM5uVDy
	TmLw6Pw+AqKDLOTNBytqCiPw3dBF2OfMExqail52YfIrYgOO0gk40kDuOskwmLztSMbVx/o2V/x
	WE/RSE2PCwd43Y7FRkvHr0Lc4Apq9ADMVDj1LZA+DwsQKlCnuz1glR90c9nUiNDhcqcYiRhpOtQ
	18sTx2+m4osqSB6D/8xVmavm4VyCJjC8iykbGOEPwrl4/Y2N315MCqD6CSpjLzJ/P2KieG6cYes
	1h1jdzA/iOHgVc4KLljKmxWKGukOv7wFahkbIO2ho96sjK8qK3NeM+qmm2OZupaqEiORj72zVni
	aEH7+UosTwdokmaco4RO3E6j+zBkcaZZoJEI5DfwoISGwWFukdIXQtcFsLYakKnKPuOdPxAjqO3
	Qd8B5xKIycSkRic/4ezNtYQNPP71Iv3gjYj7t51zfxtTOARD1Ek7TOOG78ZnenRUCHttvtW46wQ
	zAH58bXtLloNLONKzjx4wlaghpMGHj4EnXYLg
X-Received: by 2002:a05:6000:454a:b0:4ef:d91d:153e with SMTP id ffacd0b85a97d-4efd91d171bmr643452f8f.6.1797782939017;
        Sun, 20 Dec 2026 08:08:59 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1ccee78sm11048861f8f.48.2026.12.20.08.08.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:08:58 -0800 (PST)
Message-ID: <a0435d6b-ac33-44b7-bb39-93cce8bf983c@gmail.com>
Date: Sun, 20 Dec 2026 18:08:56 +0200
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/5] clk: qcom: Add Camano GCC, RPMh clocks and TCSR
To: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550): gcc-camano, clk-rpmh and the
TCSR clock controller probe; UFS (300 MHz AXI), USB 2.0 and the four
remoteprocs run from these clocks, and the UFS and USB GDSCs switch on.
Suspend to RAM and resume work.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
